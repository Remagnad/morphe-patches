.class public final Lj8/h1;
.super Lj8/e0;
.source "SourceFile"


# instance fields
.field public A:I

.field public B:I

.field public C:Ljava/lang/String;

.field public D:I

.field public E:I

.field public F:I

.field public G:I

.field public final p:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public final q:Ljava/util/HashMap;

.field public final r:Ljava/lang/String;

.field public final s:Lj8/g1;

.field public t:Lcom/honeyspace/data/db/SpaceDB;

.field public final u:Ljava/util/ArrayList;

.field public v:I

.field public final w:Ljava/util/ArrayList;

.field public x:Z

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/HashMap;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lj8/e0;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lj8/h1;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object p3, p0, Lj8/h1;->q:Ljava/util/HashMap;

    const-string p3, "WorkspaceItemRestoreParser"

    iput-object p3, p0, Lj8/h1;->r:Ljava/lang/String;

    new-instance p3, Lj8/g1;

    invoke-direct {p3, p1, p2}, Lj8/g1;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    iput-object p3, p0, Lj8/h1;->s:Lj8/g1;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lj8/h1;->u:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lj8/h1;->w:Ljava/util/ArrayList;

    const/4 p1, -0x1

    iput p1, p0, Lj8/h1;->z:I

    iput p1, p0, Lj8/h1;->A:I

    iput p1, p0, Lj8/h1;->B:I

    const-string p2, ""

    iput-object p2, p0, Lj8/h1;->C:Ljava/lang/String;

    iput p1, p0, Lj8/h1;->D:I

    iput p1, p0, Lj8/h1;->E:I

    iput p1, p0, Lj8/h1;->F:I

    iput p1, p0, Lj8/h1;->G:I

    return-void
.end method


# virtual methods
.method public final A(Ljava/lang/String;Ljava/lang/String;)Landroid/content/ComponentName;
    .locals 3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-nez v0, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    if-eqz v0, :cond_2

    goto :goto_3

    :cond_2
    new-instance v0, Landroid/content/ComponentName;

    invoke-direct {v0, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Lj8/e0;->e:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    :try_start_0
    invoke-virtual {p0, v0, v2}, Landroid/content/pm/PackageManager;->getReceiverInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    new-array v0, v1, [Ljava/lang/String;

    aput-object p1, v0, v2

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->currentToCanonicalPackageNames([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    aget-object v0, v0, v2

    invoke-direct {v1, v0, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_1
    invoke-virtual {p0, v1, v2}, Landroid/content/pm/PackageManager;->getReceiverInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v0, v1

    :goto_2
    return-object v0

    :catch_1
    new-instance p0, Landroid/content/ComponentName;

    invoke-direct {p0, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_3
    :goto_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public final B(IZ)V
    .locals 43

    move-object/from16 v0, p0

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v3, 0x0

    const-string v4, "spaceDB"

    iget-object v5, v0, Lj8/h1;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v5, v1, :cond_1

    iget-object v1, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    new-instance v15, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v6, v15

    const/4 v7, 0x1

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->HOME_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v8

    const/16 v9, -0xa

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-object v2, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x7fb8

    const/16 v23, 0x0

    invoke-direct/range {v6 .. v23}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-virtual {v1, v2}, Lw8/d;->m(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    const/4 v1, 0x1

    const/16 v24, 0x1

    goto :goto_0

    :cond_0
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_1
    iget-object v1, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v1, :cond_9

    invoke-static {v1}, Lj8/e0;->d(Lcom/honeyspace/data/db/SpaceDB;)I

    move-result v1

    move/from16 v24, v1

    const/4 v1, 0x1

    :goto_0
    add-int/lit8 v2, v24, 0x1

    iget-object v1, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    new-instance v7, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v6, v7

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    iget-object v14, v0, Lj8/h1;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x7f38

    const/16 v23, 0x0

    move-object v3, v7

    move v7, v2

    invoke-direct/range {v6 .. v23}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-virtual {v1, v3}, Lw8/d;->m(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    iget-object v1, v0, Lj8/h1;->u:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/4 v3, 0x0

    move/from16 v13, p1

    move v6, v2

    :goto_1
    if-ge v3, v13, :cond_3

    add-int/lit8 v25, v6, 0x1

    iget-object v6, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v9

    new-instance v7, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v6, v7

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    iget-object v14, v0, Lj8/h1;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x7f38

    const/16 v23, 0x0

    move-object/from16 v26, v7

    move/from16 v7, v25

    move-object/from16 v27, v9

    move v9, v2

    move v13, v3

    invoke-direct/range {v6 .. v23}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    move-object/from16 v7, v26

    move-object/from16 v6, v27

    invoke-virtual {v6, v7}, Lw8/d;->m(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    move/from16 v13, p1

    move/from16 v6, v25

    goto :goto_1

    :cond_2
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_3
    const/4 v1, 0x1

    add-int/2addr v6, v1

    iget-object v1, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object/from16 v25, v2

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v27

    const/16 v28, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    iget-object v3, v0, Lj8/h1;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    move-object/from16 v33, v3

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x7f38

    const/16 v42, 0x0

    move/from16 v26, v6

    invoke-direct/range {v25 .. v42}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-virtual {v1, v2}, Lw8/d;->m(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    if-eqz p2, :cond_6

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    if-eqz v1, :cond_4

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v5, v1, :cond_6

    :cond_4
    iget-object v1, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v1, :cond_5

    const/4 v2, 0x1

    add-int/2addr v6, v2

    invoke-virtual {v0, v1, v6}, Lj8/e0;->t(Lcom/honeyspace/data/db/SpaceDB;I)V

    goto :goto_2

    :cond_5
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_6
    :goto_2
    return-void

    :cond_7
    const/4 v0, 0x0

    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_8
    move-object v0, v3

    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_9
    move-object v0, v3

    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final C(Lcom/honeyspace/sdk/database/entity/ItemData;I)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
    .locals 37

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    const-string v3, "spaceDB"

    const/4 v4, 0x1

    const/4 v5, -0x1

    if-nez p2, :cond_7

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v6

    iput v6, v0, Lj8/h1;->F:I

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v6

    if-eq v6, v5, :cond_3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-eq v6, v7, :cond_0

    goto :goto_0

    :cond_0
    iget-object v6, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v6

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v7

    invoke-virtual {v6, v7}, Lw8/d;->h(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v0, Lj8/h1;->C:Ljava/lang/String;

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    goto :goto_1

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    :goto_0
    move v6, v4

    :goto_1
    if-eqz v6, :cond_5

    iget v6, v0, Lj8/h1;->v:I

    add-int/2addr v6, v4

    move v8, v6

    iput v6, v0, Lj8/h1;->v:I

    sget-object v9, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    iget-object v10, v0, Lj8/h1;->C:Ljava/lang/String;

    iget v6, v0, Lj8/h1;->G:I

    move/from16 v29, v6

    iget v6, v0, Lj8/h1;->D:I

    move/from16 v18, v6

    iget v6, v0, Lj8/h1;->E:I

    move/from16 v17, v6

    new-instance v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v7, v6

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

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

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const v35, 0x7dff9f8

    const/16 v36, 0x0

    invoke-direct/range {v7 .. v36}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v7, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v7

    invoke-virtual {v7, v6}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "[addFolderForMainDisplay] "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v6, v0, Lj8/h1;->v:I

    iput v6, v0, Lj8/h1;->F:I

    goto :goto_2

    :cond_4
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    :goto_2
    new-instance v6, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    iget v7, v0, Lj8/h1;->y:I

    add-int/lit8 v8, v7, 0x1

    iput v8, v0, Lj8/h1;->y:I

    iget v9, v0, Lj8/h1;->F:I

    iget-object v10, v0, Lj8/h1;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v11, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget-object v7, v0, Lj8/h1;->u:Ljava/util/ArrayList;

    iget v12, v0, Lj8/h1;->z:I

    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v12

    iget v13, v0, Lj8/h1;->A:I

    iget v14, v0, Lj8/h1;->B:I

    const/4 v15, 0x0

    const/16 v16, 0x80

    const/16 v17, 0x0

    move-object v7, v6

    invoke-direct/range {v7 .. v17}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    iget-object v7, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v7, :cond_6

    invoke-virtual {v7}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v7

    invoke-virtual {v7, v6}, Lw8/d;->n(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "[addFolderMultiDisplayPosition] "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_7
    :goto_3
    iget v6, v0, Lj8/h1;->F:I

    invoke-virtual {v1, v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    sget-object v10, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v1, v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual/range {p1 .. p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    invoke-virtual {v1, v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionX(I)V

    invoke-virtual {v1, v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionY(I)V

    iget-object v5, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v5, :cond_8

    invoke-virtual {v5}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v2

    invoke-virtual {v2, v1}, Lw8/d;->o(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v2, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    iget v3, v0, Lj8/h1;->y:I

    add-int/lit8 v7, v3, 0x1

    iput v7, v0, Lj8/h1;->y:I

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v8

    iget-object v9, v0, Lj8/h1;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget v11, v0, Lj8/h1;->F:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v15, 0x60

    const/16 v16, 0x0

    move-object v6, v2

    move/from16 v14, p2

    invoke-direct/range {v6 .. v16}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    return-object v2

    :cond_8
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final D(Lcom/honeyspace/sdk/database/entity/ItemData;Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
    .locals 13

    new-instance v11, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    iget v0, p0, Lj8/h1;->y:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lj8/h1;->y:I

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v2

    iget-object v3, p0, Lj8/h1;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v12, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget-object v0, p0, Lj8/h1;->u:Ljava/util/ArrayList;

    const-string v4, "screen"

    invoke-static {p0, p2, v4}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v5

    const-string v0, "x"

    invoke-static {p0, p2, v0}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v6

    const-string v0, "y"

    invoke-static {p0, p2, v0}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x0

    const/16 v9, 0x80

    const/4 v10, 0x0

    move-object v0, v11

    move-object v4, v12

    invoke-direct/range {v0 .. v10}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object p2

    sget-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne p2, v0, :cond_1

    iget p2, p0, Lj8/h1;->G:I

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    invoke-virtual {p1, v12}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p0, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p0

    invoke-virtual {p0, p1}, Lw8/d;->o(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    goto :goto_0

    :cond_0
    const-string p0, "spaceDB"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-object v11
.end method

.method public final E(Lorg/xmlpull/v1/XmlPullParser;ILj8/h0;Z)V
    .locals 10

    const-string v0, "Error occurred during parse settings : "

    if-nez p4, :cond_0

    iget-object v1, p0, Lj8/h1;->q:Ljava/util/HashMap;

    invoke-virtual {v1, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p3}, Lj8/e0;->g(Lj8/h0;)Lcom/honeyspace/data/db/SpaceDB;

    move-result-object v1

    iput-object v1, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    sget-object v1, Lj8/h0;->h:Lj8/h0;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne p3, v1, :cond_1

    move v4, v2

    goto :goto_0

    :cond_1
    move v4, v3

    :goto_0
    invoke-virtual {p0, p2, v4}, Lj8/h1;->B(IZ)V

    sget-object p2, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v4, 0x0

    const-string v5, "spaceDB"

    iget-object v6, p0, Lj8/h1;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v6, p2, :cond_2

    move p2, v3

    goto :goto_1

    :cond_2
    iget-object p2, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz p2, :cond_22

    invoke-static {p2}, Lj8/e0;->e(Lcom/honeyspace/data/db/SpaceDB;)I

    move-result p2

    :goto_1
    iput p2, p0, Lj8/h1;->v:I

    const/4 p2, 0x2

    if-ne p3, v1, :cond_c

    sget-object p3, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v6, p3, :cond_c

    iput-boolean v2, p0, Lj8/h1;->x:Z

    iget-object p3, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz p3, :cond_b

    invoke-virtual {p3}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p3

    invoke-virtual {p3}, Lw8/d;->d()Ljava/util/ArrayList;

    move-result-object p3

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_3
    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v8

    sget-object v9, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v8, v9, :cond_4

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v7

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->STACKED_WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v7, v8, :cond_4

    move v7, v2

    goto :goto_3

    :cond_4
    move v7, v3

    :goto_3
    if-eqz v7, :cond_3

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_4
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v6, p0, Lj8/h1;->w:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_6
    iget-object p3, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz p3, :cond_a

    invoke-virtual {p3}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p3

    invoke-virtual {p3}, Lw8/d;->c()Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p3

    :cond_7
    invoke-interface {p3}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {p3}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v4

    if-ne v4, p2, :cond_8

    move v4, v2

    goto :goto_5

    :cond_8
    move v4, v3

    :goto_5
    if-eqz v4, :cond_7

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p3

    iput p3, p0, Lj8/h1;->G:I

    goto :goto_6

    :cond_9
    new-instance p0, Ljava/util/NoSuchElementException;

    const-string p1, "List contains no element matching the predicate."

    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_b
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_c
    iput-boolean v3, p0, Lj8/h1;->x:Z

    :goto_6
    :try_start_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result p3

    :cond_d
    :goto_7
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v4, 0x3

    if-ne v1, v4, :cond_e

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v4

    if-le v4, p3, :cond_21

    :cond_e
    if-eq v1, v2, :cond_21

    if-eq v1, p2, :cond_f

    goto :goto_7

    :cond_f
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "tag "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p4, :cond_10

    const-string v4, "tagName"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Ldn/n;->x0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_10
    iget-boolean v4, p0, Lj8/h1;->x:Z
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "favorite"

    const-string v6, "pairApps"

    const-string v7, "shortcut"

    const-string v8, "deepshortcut"

    const-string v9, "multiPairApps"

    if-eqz v4, :cond_15

    if-eqz v1, :cond_1a

    :try_start_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    goto/16 :goto_8

    :sswitch_0
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    goto/16 :goto_8

    :cond_11
    invoke-virtual {p0, p1}, Lj8/h1;->H(Lorg/xmlpull/v1/XmlPullParser;)V

    goto/16 :goto_8

    :sswitch_1
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    goto/16 :goto_8

    :sswitch_2
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_12

    goto :goto_8

    :cond_12
    invoke-virtual {p0, p1, v3}, Lj8/h1;->K(Lorg/xmlpull/v1/XmlPullParser;Z)V

    goto :goto_8

    :sswitch_3
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_13

    goto :goto_8

    :cond_13
    invoke-virtual {p0, p1, v2}, Lj8/h1;->K(Lorg/xmlpull/v1/XmlPullParser;Z)V

    goto :goto_8

    :sswitch_4
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    goto :goto_8

    :cond_14
    invoke-virtual {p0, p1}, Lj8/h1;->M(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_8

    :cond_15
    if-eqz v1, :cond_1a

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_1

    goto :goto_8

    :sswitch_5
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_16

    goto :goto_8

    :cond_16
    invoke-virtual {p0, p1}, Lj8/h1;->G(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_8

    :sswitch_6
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_19

    goto :goto_8

    :sswitch_7
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_17

    goto :goto_8

    :cond_17
    invoke-virtual {p0, p1, v3}, Lj8/h1;->J(Lorg/xmlpull/v1/XmlPullParser;Z)V

    goto :goto_8

    :sswitch_8
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_18

    goto :goto_8

    :cond_18
    invoke-virtual {p0, p1, v2}, Lj8/h1;->J(Lorg/xmlpull/v1/XmlPullParser;Z)V

    goto :goto_8

    :sswitch_9
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_19

    goto :goto_8

    :cond_19
    invoke-virtual {p0, p1}, Lj8/h1;->L(Lorg/xmlpull/v1/XmlPullParser;)V

    :cond_1a
    :goto_8
    if-eqz v1, :cond_d

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4

    const v5, -0x69cd085b

    if-eq v4, v5, :cond_1f

    const v5, -0x4ba2e392

    if-eq v4, v5, :cond_1d

    const v5, -0xc2f11d5

    if-eq v4, v5, :cond_1b

    goto/16 :goto_7

    :cond_1b
    const-string v4, "stackedwidget"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    goto/16 :goto_7

    :cond_1c
    invoke-virtual {p0, p1}, Lj8/h1;->N(Lorg/xmlpull/v1/XmlPullParser;)V

    goto/16 :goto_7

    :cond_1d
    const-string v4, "folder"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    goto/16 :goto_7

    :cond_1e
    invoke-virtual {p0, p1, p4}, Lj8/h1;->I(Lorg/xmlpull/v1/XmlPullParser;Z)V

    goto/16 :goto_7

    :cond_1f
    const-string v4, "appwidget"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    goto/16 :goto_7

    :cond_20
    invoke-virtual {p0, p1}, Lj8/h1;->F(Lorg/xmlpull/v1/XmlPullParser;)V
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_7

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_9

    :catch_1
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_21
    :goto_9
    return-void

    :cond_22
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :sswitch_data_0
    .sparse-switch
        -0x61046b3b -> :sswitch_4
        -0x15e0d2ce -> :sswitch_3
        -0x146a23ba -> :sswitch_2
        0x3752a46c -> :sswitch_1
        0x3ea1c99c -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x61046b3b -> :sswitch_9
        -0x15e0d2ce -> :sswitch_8
        -0x146a23ba -> :sswitch_7
        0x3752a46c -> :sswitch_6
        0x3ea1c99c -> :sswitch_5
    .end sparse-switch
.end method

.method public final F(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 34

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "packageName"

    invoke-static {v0, v1, v2}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "className"

    invoke-static {v0, v1, v3}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lj8/h1;->A(Ljava/lang/String;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v1, "Skip parseAppWidget because of invalid componentName"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v3, "spanX"

    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v19

    const-string v3, "spanY"

    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v20

    const-string v3, "x"

    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v23

    const-string v3, "y"

    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v24

    iget-object v3, v0, Lj8/h1;->u:Ljava/util/ArrayList;

    const-string v4, "screen"

    invoke-static {v0, v1, v4}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v26

    iget-boolean v3, v0, Lj8/e0;->n:Z

    if-eqz v3, :cond_1

    sget-object v4, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    goto :goto_0

    :cond_1
    sget-object v4, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    :goto_0
    move-object v10, v4

    const-string v4, "appWidgetID"

    invoke-static {v0, v1, v4}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v1

    iget-object v4, v0, Lj8/h1;->s:Lj8/g1;

    if-eqz v3, :cond_2

    move v15, v1

    goto :goto_1

    :cond_2
    invoke-virtual {v4, v1}, Lj8/g1;->b(I)I

    move-result v5

    move v15, v5

    :goto_1
    if-nez v3, :cond_3

    invoke-virtual {v4, v1, v15, v2}, Lj8/g1;->a(IILandroid/content/ComponentName;)Z

    move-result v1

    if-nez v1, :cond_3

    return-void

    :cond_3
    new-instance v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v4, v1

    iget v3, v0, Lj8/h1;->v:I

    add-int/lit8 v3, v3, 0x1

    move v5, v3

    iput v3, v0, Lj8/h1;->v:I

    sget-object v6, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v2, 0x0

    move v3, v15

    move v15, v2

    const/16 v16, 0x0

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v17

    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    sget-object v25, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const v32, 0x7c32fcc

    const/16 v33, 0x0

    move v10, v3

    invoke-direct/range {v4 .. v33}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v2, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v2

    invoke-virtual {v2, v1}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[parseAppWidget] "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_4
    const-string v0, "spaceDB"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public final G(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 3

    iget v0, p0, Lj8/h1;->v:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lj8/h1;->v:I

    iget-object v1, p0, Lj8/h1;->u:Ljava/util/ArrayList;

    const-string v2, "screen"

    invoke-static {p0, p1, v2}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, p1, v2}, Lj8/e0;->j(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    const-string v1, "x"

    invoke-static {p0, p1, v1}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionX(I)V

    const-string v1, "y"

    invoke-static {p0, p1, v1}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionY(I)V

    iget-object p1, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p1

    invoke-virtual {p1, v0}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "[parseApplication] "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p0, "spaceDB"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final H(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2

    invoke-virtual {p0, p1}, Lj8/h1;->y(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lj8/h1;->u(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    :cond_0
    invoke-virtual {p0, v0, p1}, Lj8/h1;->D(Lcom/honeyspace/sdk/database/entity/ItemData;Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p1

    iget-object v0, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lw8/d;->n(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[parseApplicationForHomeOnlyFront] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_1
    const-string p0, "spaceDB"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final I(Lorg/xmlpull/v1/XmlPullParser;Z)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-boolean v2, v0, Lj8/h1;->x:Z

    const-string v3, "y"

    const-string v4, "x"

    const-string v5, "screen"

    const-string v6, "spaceDB"

    const/4 v8, 0x1

    if-eqz v2, :cond_0

    invoke-static {v0, v1, v5}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lj8/h1;->z:I

    invoke-static {v0, v1, v4}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lj8/h1;->A:I

    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lj8/h1;->B:I

    const-string v2, "title"

    invoke-static {v0, v1, v2}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lj8/h1;->C:Ljava/lang/String;

    const-string v2, "color"

    invoke-static {v0, v1, v2}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lj8/h1;->D:I

    const-string v2, "options"

    invoke-static {v0, v1, v2}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lj8/h1;->E:I

    const/4 v2, -0x1

    goto :goto_0

    :cond_0
    iget v2, v0, Lj8/h1;->v:I

    add-int/2addr v2, v8

    iput v2, v0, Lj8/h1;->v:I

    iget-object v9, v0, Lj8/h1;->u:Ljava/util/ArrayList;

    invoke-static {v0, v1, v5}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    invoke-virtual {v0, v1, v2, v9}, Lj8/e0;->l(Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v9

    invoke-static {v0, v1, v4}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v9, v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionX(I)V

    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v9, v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionY(I)V

    iget-object v3, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v3, :cond_16

    invoke-virtual {v3}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v3

    invoke-virtual {v3, v9}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[parseFolder] "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v3

    :goto_1
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v4

    const/4 v9, 0x3

    if-ne v4, v9, :cond_1

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v9

    if-le v9, v3, :cond_15

    :cond_1
    if-eq v4, v8, :cond_15

    const/4 v9, 0x2

    if-eq v4, v9, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "tag "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v9, "tagName"

    if-eqz p2, :cond_3

    invoke-static {v4, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4}, Ldn/n;->x0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_3
    iget-boolean v10, v0, Lj8/h1;->x:Z

    const/4 v11, 0x0

    const-string v12, "favorite"

    const-string v13, "pairApps"

    const-string v14, "shortcut"

    const-string v15, "deepshortcut"

    const-string v7, "multiPairApps"

    if-eqz v10, :cond_e

    invoke-static {v4, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto/16 :goto_2

    :cond_4
    invoke-static {v0, v1, v5}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v4

    invoke-virtual/range {p0 .. p1}, Lj8/h1;->y(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v7

    if-nez v7, :cond_5

    invoke-virtual {v0, v1, v4}, Lj8/h1;->u(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v7

    :cond_5
    invoke-virtual {v0, v7, v4}, Lj8/h1;->C(Lcom/honeyspace/sdk/database/entity/ItemData;I)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v4

    goto :goto_3

    :sswitch_1
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    goto :goto_2

    :sswitch_2
    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    goto :goto_2

    :cond_6
    invoke-static {v0, v1, v5}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v4

    invoke-virtual/range {p0 .. p1}, Lj8/h1;->z(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v7

    if-nez v7, :cond_7

    invoke-virtual {v0, v1, v11, v4}, Lj8/h1;->x(Lorg/xmlpull/v1/XmlPullParser;ZI)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v7

    :cond_7
    invoke-virtual {v0, v7, v4}, Lj8/h1;->C(Lcom/honeyspace/sdk/database/entity/ItemData;I)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v4

    goto :goto_3

    :sswitch_3
    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    goto :goto_2

    :cond_8
    invoke-static {v0, v1, v5}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v4

    invoke-virtual/range {p0 .. p1}, Lj8/h1;->z(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v7

    if-nez v7, :cond_9

    invoke-virtual {v0, v1, v8, v4}, Lj8/h1;->x(Lorg/xmlpull/v1/XmlPullParser;ZI)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v7

    :cond_9
    invoke-virtual {v0, v7, v4}, Lj8/h1;->C(Lcom/honeyspace/sdk/database/entity/ItemData;I)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v4

    goto :goto_3

    :sswitch_4
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    goto :goto_2

    :cond_a
    invoke-static {v0, v1, v5}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v4

    invoke-virtual/range {p0 .. p1}, Lj8/h1;->z(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v7

    if-nez v7, :cond_b

    invoke-virtual {v0, v1, v4}, Lj8/h1;->w(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v7

    :cond_b
    invoke-virtual {v0, v7, v4}, Lj8/h1;->C(Lcom/honeyspace/sdk/database/entity/ItemData;I)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v4

    goto :goto_3

    :goto_2
    const/4 v4, 0x0

    :goto_3
    if-nez v4, :cond_c

    goto/16 :goto_1

    :cond_c
    iget-object v7, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v7, :cond_d

    invoke-virtual {v7}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v7

    invoke-virtual {v7, v4}, Lw8/d;->n(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "[parseFolderChildForHomeOnlyFront] "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_d
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_e
    invoke-static {v4, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_1

    goto :goto_4

    :sswitch_5
    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f

    goto :goto_4

    :cond_f
    iget v4, v0, Lj8/h1;->v:I

    add-int/2addr v4, v8

    iput v4, v0, Lj8/h1;->v:I

    invoke-virtual {v0, v4, v2, v1, v11}, Lj8/e0;->i(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v4

    goto :goto_5

    :sswitch_6
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_12

    goto :goto_4

    :sswitch_7
    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    goto :goto_4

    :cond_10
    iget v4, v0, Lj8/h1;->v:I

    add-int/2addr v4, v8

    iput v4, v0, Lj8/h1;->v:I

    invoke-virtual {v0, v4, v2, v1, v11}, Lj8/e0;->o(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v4

    goto :goto_5

    :sswitch_8
    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    goto :goto_4

    :cond_11
    iget v4, v0, Lj8/h1;->v:I

    add-int/2addr v4, v8

    iput v4, v0, Lj8/h1;->v:I

    invoke-virtual {v0, v4, v2, v1, v8}, Lj8/e0;->o(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v4

    goto :goto_5

    :sswitch_9
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_12

    goto :goto_4

    :cond_12
    iget v4, v0, Lj8/h1;->v:I

    add-int/2addr v4, v8

    iput v4, v0, Lj8/h1;->v:I

    invoke-virtual {v0, v1, v4, v2}, Lj8/e0;->m(Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v4

    goto :goto_5

    :goto_4
    const/4 v4, 0x0

    :goto_5
    if-nez v4, :cond_13

    goto/16 :goto_1

    :cond_13
    iget-object v7, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v7, :cond_14

    invoke-virtual {v7}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v7

    invoke-virtual {v7, v4}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "[parseFolderChild] "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_14
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_15
    return-void

    :cond_16
    const/4 v0, 0x0

    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :sswitch_data_0
    .sparse-switch
        -0x61046b3b -> :sswitch_4
        -0x15e0d2ce -> :sswitch_3
        -0x146a23ba -> :sswitch_2
        0x3752a46c -> :sswitch_1
        0x3ea1c99c -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x61046b3b -> :sswitch_9
        -0x15e0d2ce -> :sswitch_8
        -0x146a23ba -> :sswitch_7
        0x3752a46c -> :sswitch_6
        0x3ea1c99c -> :sswitch_5
    .end sparse-switch
.end method

.method public final J(Lorg/xmlpull/v1/XmlPullParser;Z)V
    .locals 3

    iget v0, p0, Lj8/h1;->v:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lj8/h1;->v:I

    iget-object v1, p0, Lj8/h1;->u:Ljava/util/ArrayList;

    const-string v2, "screen"

    invoke-static {p0, p1, v2}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1, p1, p2}, Lj8/e0;->p(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p2

    const-string v0, "x"

    invoke-static {p0, p1, v0}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionX(I)V

    const-string v0, "y"

    invoke-static {p0, p1, v0}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionY(I)V

    iget-object p1, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p1

    invoke-virtual {p1, p2}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "[parserShortcut] "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p0, "spaceDB"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final K(Lorg/xmlpull/v1/XmlPullParser;Z)V
    .locals 1

    invoke-virtual {p0, p1}, Lj8/h1;->z(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    invoke-virtual {p0, p1, p2, v0}, Lj8/h1;->x(Lorg/xmlpull/v1/XmlPullParser;ZI)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    :cond_0
    invoke-virtual {p0, v0, p1}, Lj8/h1;->D(Lcom/honeyspace/sdk/database/entity/ItemData;Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p1

    iget-object p2, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p2

    invoke-virtual {p2, p1}, Lw8/d;->n(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "[parseShortcutForFront] "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_1
    const-string p0, "spaceDB"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final L(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 3

    iget v0, p0, Lj8/h1;->v:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lj8/h1;->v:I

    iget-object v1, p0, Lj8/h1;->u:Ljava/util/ArrayList;

    const-string v2, "screen"

    invoke-static {p0, p1, v2}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lj8/e0;->n(Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    const-string v1, "x"

    invoke-static {p0, p1, v1}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionX(I)V

    const-string v1, "y"

    invoke-static {p0, p1, v1}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionY(I)V

    iget-object p1, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p1

    invoke-virtual {p1, v0}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "[parserPairApps] "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p0, "spaceDB"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final M(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2

    invoke-virtual {p0, p1}, Lj8/h1;->z(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lj8/h1;->w(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    :cond_0
    invoke-virtual {p0, v0, p1}, Lj8/h1;->D(Lcom/honeyspace/sdk/database/entity/ItemData;Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p1

    iget-object v0, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lw8/d;->n(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[parserPairAppsForFront] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_1
    const-string p0, "spaceDB"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final N(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 67

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "spanX"

    invoke-static {v0, v1, v2}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v18

    const-string v13, "spanY"

    invoke-static {v0, v1, v13}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v19

    const-string v3, "x"

    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v22

    const-string v3, "y"

    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v23

    iget-object v3, v0, Lj8/h1;->u:Ljava/util/ArrayList;

    const-string v4, "screen"

    invoke-static {v0, v1, v4}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v25

    const-string v3, "options"

    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v33

    iget-boolean v15, v0, Lj8/e0;->n:Z

    if-eqz v15, :cond_0

    sget-object v3, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    goto :goto_0

    :cond_0
    sget-object v3, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    :goto_0
    move-object/from16 v16, v3

    new-instance v14, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v3, v14

    iget v4, v0, Lj8/h1;->v:I

    const/4 v12, 0x1

    add-int/lit8 v5, v4, 0x1

    move v4, v5

    iput v5, v0, Lj8/h1;->v:I

    sget-object v5, Lcom/honeyspace/sdk/database/field/ItemType;->STACKED_WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v17, 0x0

    move-object/from16 v12, v17

    const/16 v17, 0x0

    move-object/from16 v34, v14

    move/from16 v14, v17

    move/from16 v35, v15

    move/from16 v15, v17

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v16

    const/16 v17, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    sget-object v24, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const v31, 0x7c32ddc

    const/16 v32, 0x0

    move-object/from16 v36, v13

    move/from16 v13, v33

    invoke-direct/range {v3 .. v32}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v3, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    const/4 v4, 0x0

    const-string v5, "spaceDB"

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v3

    move-object/from16 v6, v34

    invoke-virtual {v3, v6}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "[parserStackedWidget] "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v3, v0, Lj8/h1;->v:I

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v6

    const/4 v7, 0x0

    move/from16 v54, v7

    :goto_1
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v7

    const/4 v8, 0x3

    if-ne v7, v8, :cond_1

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v8

    if-le v8, v6, :cond_8

    :cond_1
    const/4 v8, 0x1

    if-eq v7, v8, :cond_8

    const/4 v9, 0x2

    if-eq v7, v9, :cond_2

    goto :goto_1

    :cond_2
    const-string v7, "packageName"

    invoke-static {v0, v1, v7}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "className"

    invoke-static {v0, v1, v9}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v7, v9}, Lj8/h1;->A(Ljava/lang/String;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v7

    if-eqz v35, :cond_3

    sget-object v9, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    goto :goto_2

    :cond_3
    sget-object v9, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    :goto_2
    const-string v10, "appWidgetID"

    invoke-static {v0, v1, v10}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v10

    iget-object v11, v0, Lj8/h1;->s:Lj8/g1;

    if-eqz v35, :cond_4

    move v12, v10

    goto :goto_3

    :cond_4
    invoke-virtual {v11, v10}, Lj8/g1;->b(I)I

    move-result v12

    :goto_3
    if-eqz v7, :cond_7

    if-nez v35, :cond_5

    invoke-virtual {v11, v10, v12, v7}, Lj8/g1;->a(IILandroid/content/ComponentName;)Z

    move-result v10

    if-nez v10, :cond_5

    goto/16 :goto_4

    :cond_5
    iget v10, v0, Lj8/h1;->v:I

    add-int/2addr v10, v8

    move/from16 v38, v10

    iput v10, v0, Lj8/h1;->v:I

    sget-object v39, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v7}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v42

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v50

    const/16 v44, 0x0

    const/16 v45, 0x0

    invoke-static {v0, v1, v2}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v52

    move-object/from16 v7, v36

    invoke-static {v0, v1, v7}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v53

    sget-object v58, Lcom/honeyspace/sdk/database/field/ContainerType;->STACK_WIDGET:Lcom/honeyspace/sdk/database/field/ContainerType;

    add-int/lit8 v9, v54, 0x1

    new-instance v10, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v37, v10

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v51, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const v65, 0x7ce2fcc

    const/16 v66, 0x0

    move/from16 v43, v12

    move/from16 v59, v3

    invoke-direct/range {v37 .. v66}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v11, v0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v11, :cond_6

    invoke-virtual {v11}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v11

    invoke-virtual {v11, v10}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "[parserInternalWidgets] "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move/from16 v54, v9

    goto :goto_5

    :cond_6
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_7
    :goto_4
    move-object/from16 v7, v36

    :goto_5
    move-object/from16 v36, v7

    goto/16 :goto_1

    :cond_8
    return-void

    :cond_9
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lj8/h1;->r:Ljava/lang/String;

    return-object p0
.end method

.method public final u(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 3

    iget v0, p0, Lj8/h1;->v:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lj8/h1;->v:I

    iget v2, p0, Lj8/h1;->G:I

    invoke-virtual {p0, v0, v2, p1, v1}, Lj8/e0;->j(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p2, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p2

    invoke-virtual {p2, p1}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "[addApplicationForMainDisplay] "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object p1

    :cond_0
    const-string p0, "spaceDB"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final v(Lj8/h0;I)V
    .locals 0

    invoke-virtual {p0, p1}, Lj8/e0;->g(Lj8/h0;)Lcom/honeyspace/data/db/SpaceDB;

    move-result-object p1

    iput-object p1, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1}, Lj8/h1;->B(IZ)V

    return-void
.end method

.method public final w(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 2

    iget v0, p0, Lj8/h1;->v:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lj8/h1;->v:I

    iget v1, p0, Lj8/h1;->G:I

    invoke-virtual {p0, p1, v0, v1}, Lj8/e0;->n(Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p2, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p2

    invoke-virtual {p2, p1}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "[addPairAppsForMainDisplay] "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object p1

    :cond_0
    const-string p0, "spaceDB"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final x(Lorg/xmlpull/v1/XmlPullParser;ZI)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 2

    iget v0, p0, Lj8/h1;->v:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lj8/h1;->v:I

    iget v1, p0, Lj8/h1;->G:I

    invoke-virtual {p0, v0, v1, p1, p2}, Lj8/e0;->p(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p2, p0, Lj8/h1;->t:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p2

    invoke-virtual {p2, p1}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "[addShortcutForMainDisplay] "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object p1

    :cond_0
    const-string p0, "spaceDB"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final y(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 3

    const-string v0, "packageName"

    invoke-static {p0, p1, v0}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "className"

    invoke-static {p0, p1, v1}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lj8/e0;->s(Ljava/lang/String;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object p1

    iget-object p0, p0, Lj8/h1;->w:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemData;

    return-object v0
.end method

.method public final z(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 3

    const-string v0, "uri"

    invoke-static {p0, p1, v0}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    return-object v1

    :cond_1
    iget-object p0, p0, Lj8/h1;->w:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move-object v1, v0

    :cond_3
    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    return-object v1
.end method
