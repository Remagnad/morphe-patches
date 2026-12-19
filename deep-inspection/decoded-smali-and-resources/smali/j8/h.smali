.class public final Lj8/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Ljava/lang/String;

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/String;

.field public k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

.field public final l:Ljava/util/List;

.field public final m:Lmm/j;

.field public final n:Ljava/util/ArrayList;

.field public o:Lj8/p0;

.field public p:Lj8/c0;

.field public q:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "source"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj8/h;->e:Landroid/content/Context;

    iput-object p2, p0, Lj8/h;->h:Ljava/lang/String;

    iput-object p3, p0, Lj8/h;->i:Ljava/lang/String;

    const-string p2, "BackupManager"

    iput-object p2, p0, Lj8/h;->j:Ljava/lang/String;

    const-class p2, Lcom/honeyspace/data/db/SpaceDB;

    const-string p3, "OneUI.db"

    invoke-static {p1, p2, p3}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object p3

    invoke-virtual {p3}, Lf3/b0;->b()V

    invoke-virtual {p3}, Lf3/b0;->a()Lf3/d0;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/data/db/SpaceDB;

    const-string v0, "HomeOnly.db"

    invoke-static {p1, p2, v0}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object v0

    invoke-virtual {v0}, Lf3/b0;->b()V

    invoke-virtual {v0}, Lf3/b0;->a()Lf3/d0;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/data/db/SpaceDB;

    const-string v1, "Easy.db"

    invoke-static {p1, p2, v1}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object p1

    invoke-virtual {p1}, Lf3/b0;->b()V

    invoke-virtual {p1}, Lf3/b0;->a()Lf3/d0;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/data/db/SpaceDB;

    const/4 p2, 0x3

    new-array p2, p2, [Lmm/f;

    new-instance v1, Lmm/f;

    sget-object v2, Lcom/honeyspace/common/di/HoneySpaceType;->ONE_UI_HOME_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    invoke-direct {v1, v2, p3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p3, 0x0

    aput-object v1, p2, p3

    new-instance p3, Lmm/f;

    sget-object v1, Lcom/honeyspace/common/di/HoneySpaceType;->HOME_ONLY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    invoke-direct {p3, v1, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x1

    aput-object p3, p2, v0

    new-instance p3, Lmm/f;

    sget-object v0, Lcom/honeyspace/common/di/HoneySpaceType;->EASY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    invoke-direct {p3, v0, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x2

    aput-object p3, p2, p1

    invoke-static {p2}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lj8/h;->l:Ljava/util/List;

    new-instance p1, Lg1/y;

    const/16 p2, 0x11

    invoke-direct {p1, p2, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lj8/h;->m:Lmm/j;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lj8/h;->n:Ljava/util/ArrayList;

    return-void
.end method

.method public static c(Lmm/f;Lcom/honeyspace/sdk/database/field/DisplayType;)Lj8/j;
    .locals 7

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object p0, p0, Lmm/f;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p0

    invoke-virtual {p0}, Lw8/d;->c()Ljava/util/ArrayList;

    move-result-object p0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v5

    if-lez v5, :cond_1

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    if-ne v4, p1, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, -0x1

    move v2, p1

    move v3, v2

    :cond_3
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v2

    goto :goto_2

    :cond_4
    sget-object v6, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p1

    goto :goto_2

    :cond_5
    sget-object v6, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v3

    goto :goto_2

    :cond_6
    sget-object v6, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v5

    if-ne v5, v2, :cond_7

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    if-ne v5, v3, :cond_3

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_8
    new-instance p0, Lj8/j;

    invoke-direct {p0, v0, p1, v1}, Lj8/j;-><init>(Ljava/util/LinkedHashSet;ILjava/util/LinkedHashSet;)V

    return-object p0
.end method


# virtual methods
.method public final a(Lorg/xmlpull/v1/XmlSerializer;Lcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v8, p2

    iget-object v9, v0, Lj8/h;->l:Ljava/util/List;

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    iget-object v4, v0, Lj8/h;->n:Ljava/util/ArrayList;

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-eqz v3, :cond_27

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmm/f;

    new-instance v6, Lj8/e1;

    iget-object v7, v3, Lmm/f;->e:Ljava/lang/Object;

    check-cast v7, Lcom/honeyspace/common/di/HoneySpaceType;

    invoke-direct {v6, v7}, Lj8/e1;-><init>(Lcom/honeyspace/common/di/HoneySpaceType;)V

    new-instance v7, Lmm/f;

    iget-object v15, v3, Lmm/f;->e:Ljava/lang/Object;

    invoke-direct {v7, v15, v6}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v3, Lmm/f;->h:Ljava/lang/Object;

    check-cast v4, Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {v4}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v7

    invoke-virtual {v7}, Lw8/d;->d()Ljava/util/ArrayList;

    move-result-object v7

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v17, v12

    check-cast v17, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual/range {v17 .. v17}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v11

    sget-object v17, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual/range {v17 .. v17}, Lcom/honeyspace/sdk/UserHandleWrapper;->getMyUserId()I

    move-result v10

    if-ne v11, v10, :cond_1

    move v10, v14

    goto :goto_2

    :cond_1
    move v10, v13

    :goto_2
    if-eqz v10, :cond_0

    invoke-virtual {v15, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    iput-boolean v13, v6, Lj8/e1;->b:Z

    goto :goto_0

    :cond_3
    sget-object v7, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v8, v7, :cond_b

    invoke-virtual {v4}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v7

    invoke-virtual {v7}, Lw8/d;->e()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    xor-int/2addr v10, v14

    if-eqz v10, :cond_b

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v12

    sget-object v14, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v12, v14, :cond_4

    const/4 v12, 0x1

    goto :goto_4

    :cond_4
    move v12, v13

    :goto_4
    if-eqz v12, :cond_5

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    const/4 v14, 0x1

    goto :goto_3

    :cond_6
    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-virtual {v15}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_6
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v14, v12

    check-cast v14, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v14}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v14

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getItemId()I

    move-result v13

    if-ne v14, v13, :cond_7

    const/4 v13, 0x1

    goto :goto_7

    :cond_7
    const/4 v13, 0x0

    :goto_7
    if-eqz v13, :cond_8

    goto :goto_8

    :cond_8
    const/4 v13, 0x0

    goto :goto_6

    :cond_9
    const/4 v12, 0x0

    :goto_8
    check-cast v12, Lcom/honeyspace/sdk/database/entity/ItemData;

    if-eqz v12, :cond_a

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getRank()I

    move-result v11

    invoke-virtual {v12, v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerId()I

    move-result v11

    invoke-virtual {v12, v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getPositionX()I

    move-result v11

    invoke-virtual {v12, v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionX(I)V

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getPositionY()I

    move-result v10

    invoke-virtual {v12, v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionY(I)V

    :cond_a
    const/4 v13, 0x0

    goto :goto_5

    :cond_b
    invoke-static {v3, v8}, Lj8/h;->c(Lmm/f;Lcom/honeyspace/sdk/database/field/DisplayType;)Lj8/j;

    move-result-object v7

    iget-object v10, v7, Lj8/j;->a:Ljava/util/Set;

    invoke-interface {v10}, Ljava/util/Set;->size()I

    move-result v11

    iput v11, v6, Lj8/e1;->c:I

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v15}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_c
    :goto_9
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_e

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v14}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v14

    sget-object v5, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v14, v5, :cond_d

    const/4 v5, 0x1

    goto :goto_a

    :cond_d
    const/4 v5, 0x0

    :goto_a
    if-eqz v5, :cond_c

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_e
    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    iget-object v12, v6, Lj8/e1;->e:Ljava/util/ArrayList;

    iget-object v13, v6, Lj8/e1;->d:Ljava/util/ArrayList;

    iget-object v14, v6, Lj8/e1;->f:Ljava/util/ArrayList;

    if-eqz v11, :cond_13

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v21, v2

    invoke-virtual {v4}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v2

    move-object/from16 v22, v5

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v5

    invoke-virtual {v2, v5}, Lw8/d;->i(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v2

    invoke-interface {v10, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    new-instance v5, Lj8/z;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v2

    invoke-direct {v5, v11, v2}, Lj8/z;-><init>(Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    invoke-virtual {v13, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_f
    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v5

    iget v13, v7, Lj8/j;->b:I

    if-ne v13, v5, :cond_10

    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_10
    iget-object v5, v7, Lj8/j;->c:Ljava/util/Set;

    invoke-interface {v5, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11

    new-instance v5, Lj8/z;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v2

    invoke-direct {v5, v11, v2}, Lj8/z;-><init>(Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    invoke-virtual {v14, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_11
    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v2

    sget-object v5, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-virtual {v2, v5}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2

    if-lez v2, :cond_12

    new-instance v2, Lj8/z;

    const/4 v5, -0x1

    invoke-direct {v2, v11, v5}, Lj8/z;-><init>(Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_12
    :goto_c
    move-object/from16 v2, v21

    move-object/from16 v5, v22

    goto :goto_b

    :cond_13
    move-object/from16 v21, v2

    const/4 v2, 0x3

    new-array v5, v2, [Lum/c;

    sget-object v2, Lt/f;->p:Lt/f;

    const/4 v7, 0x0

    aput-object v2, v5, v7

    sget-object v2, Lt/f;->q:Lt/f;

    const/4 v7, 0x1

    aput-object v2, v5, v7

    sget-object v2, Lt/f;->r:Lt/f;

    const/4 v10, 0x2

    aput-object v2, v5, v10

    invoke-static {v5}, Lgi/k;->p([Lum/c;)Lcom/honeyspace/ui/common/widget/c;

    move-result-object v2

    invoke-static {v13, v2}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v2, v7, :cond_14

    new-instance v2, Lk0/i;

    const/4 v5, 0x6

    invoke-direct {v2, v5}, Lk0/i;-><init>(I)V

    invoke-static {v12, v2}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_14
    new-array v2, v10, [Lum/c;

    sget-object v5, Lt/f;->s:Lt/f;

    const/4 v10, 0x0

    aput-object v5, v2, v10

    sget-object v5, Lt/f;->o:Lt/f;

    aput-object v5, v2, v7

    invoke-static {v2}, Lgi/k;->p([Lum/c;)Lcom/honeyspace/ui/common/widget/c;

    move-result-object v2

    invoke-static {v14, v2}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v8, v2, :cond_26

    invoke-virtual/range {p0 .. p0}, Lj8/h;->d()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-virtual {v4}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v2

    invoke-virtual {v2}, Lw8/d;->e()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    xor-int/2addr v5, v7

    if-eqz v5, :cond_1c

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_15
    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_17

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v10

    sget-object v11, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v10, v11, :cond_16

    const/4 v10, 0x1

    goto :goto_e

    :cond_16
    const/4 v10, 0x0

    :goto_e
    if-eqz v10, :cond_15

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_17
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_18
    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-virtual {v15}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_19
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v11

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getItemId()I

    move-result v12

    if-ne v11, v12, :cond_1a

    const/4 v11, 0x1

    goto :goto_10

    :cond_1a
    const/4 v11, 0x0

    :goto_10
    if-eqz v11, :cond_19

    goto :goto_11

    :cond_1b
    const/4 v10, 0x0

    :goto_11
    check-cast v10, Lcom/honeyspace/sdk/database/entity/ItemData;

    if-eqz v10, :cond_18

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getRank()I

    move-result v7

    invoke-virtual {v10, v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerId()I

    move-result v7

    invoke-virtual {v10, v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getPositionX()I

    move-result v7

    invoke-virtual {v10, v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionX(I)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getPositionY()I

    move-result v5

    invoke-virtual {v10, v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionY(I)V

    goto :goto_f

    :cond_1c
    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-static {v3, v2}, Lj8/h;->c(Lmm/f;Lcom/honeyspace/sdk/database/field/DisplayType;)Lj8/j;

    move-result-object v2

    iget-object v3, v2, Lj8/j;->a:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v5

    iput v5, v6, Lj8/e1;->g:I

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v15}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1d
    :goto_12
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1f

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v11

    sget-object v12, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v11, v12, :cond_1e

    const/4 v11, 0x1

    goto :goto_13

    :cond_1e
    const/4 v11, 0x0

    :goto_13
    if-eqz v11, :cond_1d

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_1f
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_20
    :goto_14
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    iget-object v10, v6, Lj8/e1;->i:Ljava/util/ArrayList;

    iget-object v11, v6, Lj8/e1;->h:Ljava/util/ArrayList;

    iget-object v12, v6, Lj8/e1;->j:Ljava/util/ArrayList;

    if-eqz v7, :cond_24

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v4}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v13

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v14

    invoke-virtual {v13, v14}, Lw8/d;->i(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v13

    invoke-interface {v3, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_21

    new-instance v10, Lj8/z;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v12

    invoke-direct {v10, v7, v12}, Lj8/z;-><init>(Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_21
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v11

    iget v14, v2, Lj8/j;->b:I

    if-ne v14, v11, :cond_22

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_22
    iget-object v10, v2, Lj8/j;->c:Ljava/util/Set;

    invoke-interface {v10, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_23

    new-instance v10, Lj8/z;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v11

    invoke-direct {v10, v7, v11}, Lj8/z;-><init>(Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_23
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v10

    sget-object v11, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-virtual {v10, v11}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v10

    if-lez v10, :cond_20

    new-instance v10, Lj8/z;

    const/4 v13, -0x1

    invoke-direct {v10, v7, v13}, Lj8/z;-><init>(Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_24
    const/4 v7, 0x3

    new-array v2, v7, [Lum/c;

    sget-object v3, Lt/f;->u:Lt/f;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lt/f;->v:Lt/f;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    sget-object v3, Lt/f;->w:Lt/f;

    const/4 v5, 0x2

    aput-object v3, v2, v5

    invoke-static {v2}, Lgi/k;->p([Lum/c;)Lcom/honeyspace/ui/common/widget/c;

    move-result-object v2

    invoke-static {v11, v2}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v2, v4, :cond_25

    new-instance v2, Lk0/i;

    const/4 v3, 0x7

    invoke-direct {v2, v3}, Lk0/i;-><init>(I)V

    invoke-static {v10, v2}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_25
    new-array v2, v5, [Lum/c;

    sget-object v3, Lt/f;->x:Lt/f;

    const/4 v5, 0x0

    aput-object v3, v2, v5

    sget-object v3, Lt/f;->t:Lt/f;

    aput-object v3, v2, v4

    invoke-static {v2}, Lgi/k;->p([Lum/c;)Lcom/honeyspace/ui/common/widget/c;

    move-result-object v2

    invoke-static {v12, v2}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_26
    move-object/from16 v2, v21

    goto/16 :goto_0

    :cond_27
    move v5, v13

    const/4 v13, -0x1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmm/f;

    iget-object v3, v3, Lmm/f;->h:Ljava/lang/Object;

    check-cast v3, Lj8/e1;

    iget-boolean v3, v3, Lj8/e1;->b:Z

    if-eqz v3, :cond_28

    const-string v3, "home,hotseat,appOrder"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_28
    const/4 v3, 0x1

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmm/f;

    iget-object v3, v5, Lmm/f;->h:Ljava/lang/Object;

    check-cast v3, Lj8/e1;

    iget-boolean v3, v3, Lj8/e1;->b:Z

    const/16 v5, 0x2c

    if-eqz v3, :cond_2b

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_29

    const/4 v3, 0x1

    goto :goto_15

    :cond_29
    const/4 v3, 0x0

    :goto_15
    if-eqz v3, :cond_2a

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2a
    const-string v3, "homeOnly,"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "hotseat_homeOnly"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2b
    const/4 v3, 0x2

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lmm/f;

    iget-object v3, v6, Lmm/f;->h:Ljava/lang/Object;

    check-cast v3, Lj8/e1;

    iget-boolean v3, v3, Lj8/e1;->b:Z

    if-eqz v3, :cond_2e

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_2c

    const/4 v3, 0x1

    goto :goto_16

    :cond_2c
    const/4 v3, 0x0

    :goto_16
    if-eqz v3, :cond_2d

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2d
    const-string v3, "home_easy,"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "hotseat_easy,"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "appOrder_easy"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "makeItemGroupList().toString()"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "\n"

    invoke-interface {v1, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v3, "category"

    const/4 v5, 0x0

    invoke-interface {v1, v5, v3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v1, v5, v3}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v1, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2f

    const/4 v1, 0x1

    goto :goto_17

    :cond_2f
    const/4 v1, 0x0

    :goto_17
    if-eqz v1, :cond_32

    iget-object v1, v0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    const-string v2, "bnrResult"

    if-eqz v1, :cond_31

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setResult(I)V

    iget-object v1, v0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz v1, :cond_30

    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setErrorCode(I)V

    const-string v1, "backupItemGroups category is empty"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_18

    :cond_30
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_31
    const/4 v0, 0x0

    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_32
    const-string v1, "backupItemGroups category : "

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_18
    iget-object v1, v0, Lj8/h;->o:Lj8/p0;

    const-string v11, "settingBackup"

    if-eqz v1, :cond_66

    const-string v2, "displayType"

    invoke-static {v8, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "--backupCommonSettings--"

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Lj8/p0;->d()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getShowNotificationPanel()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "backupNotificationPanelExpansion : "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, v1, Lj8/p0;->h:Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v5, "notification_panel_setting"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Lj8/p0;->d()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "backupLockScreenLayout : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v5, "lock_layout_setting"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v1, Lj8/p0;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    const-string v5, "globalSettingsDataSource"

    if-eqz v2, :cond_65

    sget-object v7, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getBADGE_ENABLE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v12

    invoke-interface {v2, v12}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_33

    goto :goto_19

    :cond_33
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v12, 0x1

    if-ne v2, v12, :cond_34

    const/4 v2, 0x1

    goto :goto_1a

    :cond_34
    :goto_19
    const/4 v2, 0x0

    :goto_1a
    iget-object v12, v1, Lj8/p0;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz v12, :cond_64

    invoke-virtual {v7}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getBADGE_TYPE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v7

    invoke-interface {v12, v7}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-nez v7, :cond_35

    goto :goto_1b

    :cond_35
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-nez v7, :cond_36

    const/4 v7, 0x1

    goto :goto_1c

    :cond_36
    :goto_1b
    const/4 v7, 0x0

    :goto_1c
    if-eqz v2, :cond_38

    if-eqz v7, :cond_37

    const/4 v13, 0x0

    goto :goto_1d

    :cond_37
    const/4 v13, 0x1

    goto :goto_1d

    :cond_38
    if-eqz v7, :cond_39

    goto :goto_1d

    :cond_39
    const/4 v2, -0x2

    move v13, v2

    :goto_1d
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v7, "backupBadgeSetting : "

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v2, "badge_on_off_setting"

    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v2, v7}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v1, Lj8/p0;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz v2, :cond_63

    sget-object v5, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->INSTANCE:Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->getKEY_GLOBAL_SETTING_PORTRAIT_MODE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v5

    invoke-interface {v2, v5}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_3a

    goto :goto_1e

    :cond_3a
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v5, 0x1

    if-ne v2, v5, :cond_3b

    const/4 v2, 0x1

    goto :goto_1f

    :cond_3b
    :goto_1e
    const/4 v2, 0x0

    :goto_1f
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "backupPortraitOnlySetting : "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v5, "only_portrait_mode_setting"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Lj8/p0;->d()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getAddNewAppAutomatic()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v5, "add_icon_to_home_setting"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "com.honeyspace.recents.data.prefs"

    iget-object v5, v1, Lj8/p0;->e:Landroid/content/Context;

    const/4 v6, 0x0

    invoke-virtual {v5, v2, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v6, "pref_overview_recommended_apps"

    const/4 v7, 0x1

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "backupSuggestedApps : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v6, "suggested_apps"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v6, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Lj8/p0;->d()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getQuickAccessFinder()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "backupQuickAccessFinder : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v6, "quick_access_finder"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v6, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Lj8/p0;->d()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPageContents()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "backupZeroPageContent : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v6, "minusOnePageChangedApp"

    invoke-virtual {v1, v6, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Lj8/p0;->d()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "backupZeroPage : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v6, "zeroPage"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v6, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v1, Lj8/p0;->k:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v2

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "backupHomeMode : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v6, "screenContent"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v6, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Lj8/p0;->d()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getCoverMainSync()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    if-eqz v2, :cond_3c

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const/4 v6, 0x1

    if-ne v2, v6, :cond_3c

    const/4 v2, 0x1

    goto :goto_20

    :cond_3c
    const/4 v2, 0x0

    :goto_20
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "backupCoverMainSync : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v6, "cover_main_sync"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v6, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v6

    if-nez v6, :cond_3d

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v2

    if-nez v2, :cond_3d

    const/4 v2, 0x1

    goto :goto_21

    :cond_3d
    const/4 v2, 0x0

    :goto_21
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "backupRestoreMaxGridSize : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v6, "restore_max_size_grid"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v6, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v8, v2, :cond_3e

    sget-object v2, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/GridList;->getFoldableCoverGridList()Ljava/util/List;

    move-result-object v2

    goto :goto_22

    :cond_3e
    invoke-static {v5}, Lj8/l;->b(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    :goto_22
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_23
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const-string v12, ","

    const-string v13, "x"

    if-eqz v7, :cond_3f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Point;

    iget v14, v7, Landroid/graphics/Point;->x:I

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v7, Landroid/graphics/Point;->y:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_23

    :cond_3f
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v7, "backupHomeSupportedGridList : "

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v6, "homeGridList.toString()"

    invoke-static {v2, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "home_grid_list"

    invoke-virtual {v1, v6, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v8, v2, :cond_40

    sget-object v2, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/GridList;->getFoldableCoverGridList()Ljava/util/List;

    move-result-object v2

    goto :goto_24

    :cond_40
    invoke-static {v5}, Lj8/l;->a(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    :goto_24
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_25
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_41

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Point;

    iget v7, v6, Landroid/graphics/Point;->x:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v6, Landroid/graphics/Point;->y:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_25

    :cond_41
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "backupAppsSupportedGridList : "

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "appsGridList.toString()"

    invoke-static {v2, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "apps_grid_list"

    invoke-virtual {v1, v5, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v2

    if-eqz v2, :cond_42

    sget-object v2, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/GridList;->getTabletFolderGridList()Ljava/util/List;

    move-result-object v2

    goto :goto_26

    :cond_42
    sget-object v2, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/GridList;->getPhoneFolderGridList()Ljava/util/List;

    move-result-object v2

    :goto_26
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_27
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_43

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Point;

    iget v7, v6, Landroid/graphics/Point;->x:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v6, Landroid/graphics/Point;->y:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_27

    :cond_43
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "backupFolderSupportedGridList : "

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "folderGridList.toString()"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "folder_grid_list"

    invoke-virtual {v1, v3, v2}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const/4 v13, 0x0

    :goto_28
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_62

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v14, v13, 0x1

    if-ltz v13, :cond_61

    check-cast v1, Lmm/f;

    iget-object v2, v1, Lmm/f;->h:Ljava/lang/Object;

    check-cast v2, Lj8/e1;

    iget-boolean v2, v2, Lj8/e1;->b:Z

    if-nez v2, :cond_44

    move-object/from16 v24, v10

    move-object/from16 v21, v12

    const/4 v2, 0x1

    const/4 v4, 0x0

    const/16 v18, 0x3

    const/16 v19, 0x2

    goto/16 :goto_30

    :cond_44
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v15, v1, Lmm/f;->e:Ljava/lang/Object;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "] backup start"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v7, v0, Lj8/h;->o:Lj8/p0;

    if-eqz v7, :cond_60

    move-object v6, v15

    check-cast v6, Lcom/honeyspace/common/di/HoneySpaceType;

    iget-object v1, v1, Lmm/f;->h:Ljava/lang/Object;

    move-object v5, v1

    check-cast v5, Lj8/e1;

    const-string v1, "type"

    invoke-static {v6, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "spaceItem"

    invoke-static {v5, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "--backupHomeSettings ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "]--"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v1, Lj8/n0;->a:[I

    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    iget-object v2, v7, Lj8/p0;->j:Landroid/util/SparseBooleanArray;

    const-string v3, "dataSources"

    const-string v4, "FolderGrid"

    const-string v20, "Required value was null."

    move-object/from16 p1, v6

    const/4 v6, 0x1

    if-eq v1, v6, :cond_4c

    const/4 v6, 0x2

    if-eq v1, v6, :cond_48

    const/4 v6, 0x3

    if-eq v1, v6, :cond_45

    move/from16 v18, v6

    move-object/from16 v24, v10

    move-object/from16 v21, v12

    const/16 v19, 0x2

    move-object/from16 v10, p1

    move-object v12, v5

    goto/16 :goto_2d

    :cond_45
    iget-object v1, v7, Lj8/p0;->dataSources:Ljava/util/Map;

    if-eqz v1, :cond_47

    const-string v2, "Easy"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_46

    check-cast v1, Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "requireNotNull(dataSourc\u2026T_EASY_SPACE_NAME]).get()"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    sget-object v2, Lj8/p0;->n:Ljava/util/List;

    goto :goto_29

    :cond_46
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_47
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_48
    const/4 v6, 0x3

    iget-object v1, v7, Lj8/p0;->dataSources:Ljava/util/Map;

    if-eqz v1, :cond_4b

    const-string v3, "HomeOnly"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_4a

    check-cast v1, Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    const-string v3, "requireNotNull(dataSourc\u2026E_ONLY_SPACE_NAME]).get()"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    if-nez v2, :cond_49

    invoke-virtual {v7, v1, v8, v4}, Lj8/p0;->b(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;)V

    :cond_49
    const-string v2, "FolderGrid_homeOnly"

    invoke-virtual {v7, v1, v8, v2}, Lj8/p0;->b(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;)V

    sget-object v2, Lj8/p0;->m:Ljava/util/List;

    :goto_29
    move-object/from16 v20, v2

    move-object/from16 v21, v12

    move-object v12, v1

    goto/16 :goto_2b

    :cond_4a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4b
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_4c
    const/4 v6, 0x3

    iget-object v1, v7, Lj8/p0;->dataSources:Ljava/util/Map;

    if-eqz v1, :cond_5f

    const-string v3, "OneUI"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_5e

    check-cast v1, Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    const-string v3, "requireNotNull(dataSourc\u2026I_HOME_SPACE_NAME]).get()"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;->getEnabled()Z

    move-result v3

    if-nez v3, :cond_4d

    move-object/from16 v21, v12

    goto :goto_2a

    :cond_4d
    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHotseatCount()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    new-instance v6, Ljava/lang/StringBuilder;

    move-object/from16 v21, v12

    const-string v12, "backupExpandHotseatCount : "

    invoke-direct {v6, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v6, v7, Lj8/p0;->h:Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v6, v10}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v6, "expand_hotseat_size"

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v6, v3}, Lj8/p0;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2a
    const/4 v3, 0x0

    const/4 v6, 0x1

    invoke-virtual {v2, v3, v6}, Landroid/util/SparseBooleanArray;->put(IZ)V

    invoke-virtual {v7, v1, v8, v4}, Lj8/p0;->b(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;)V

    sget-object v2, Lj8/p0;->l:Ljava/util/List;

    move-object v12, v1

    move-object/from16 v20, v2

    :goto_2b
    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    if-eqz v1, :cond_4f

    invoke-virtual {v7}, Lj8/p0;->d()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getCoverMainSync()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    if-eqz v1, :cond_4e

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4e

    const/4 v1, 0x1

    goto :goto_2c

    :cond_4e
    const/4 v1, 0x0

    :goto_2c
    if-eqz v1, :cond_4f

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v8, v1, :cond_4f

    iget v4, v5, Lj8/e1;->c:I

    const/4 v6, 0x1

    const/16 v22, 0x1

    move-object v1, v7

    move-object v2, v12

    move-object/from16 v3, v20

    move-object/from16 v23, v5

    move-object/from16 v5, p2

    move-object/from16 v24, v10

    const/16 v18, 0x3

    const/16 v19, 0x2

    move-object/from16 v10, p1

    move-object/from16 v25, v7

    move/from16 v7, v22

    invoke-virtual/range {v1 .. v7}, Lj8/p0;->c(Lcom/honeyspace/sdk/source/PreferenceDataSource;Ljava/util/List;ILcom/honeyspace/sdk/database/field/DisplayType;ZZ)V

    move-object/from16 v7, v23

    iget v4, v7, Lj8/e1;->g:I

    const/16 v22, 0x0

    move-object/from16 v1, v25

    move-object v12, v7

    move/from16 v7, v22

    invoke-virtual/range {v1 .. v7}, Lj8/p0;->c(Lcom/honeyspace/sdk/source/PreferenceDataSource;Ljava/util/List;ILcom/honeyspace/sdk/database/field/DisplayType;ZZ)V

    goto :goto_2d

    :cond_4f
    move-object/from16 v25, v7

    move-object/from16 v24, v10

    const/16 v18, 0x3

    const/16 v19, 0x2

    move-object/from16 v10, p1

    move-object v7, v5

    iget v4, v7, Lj8/e1;->c:I

    const/4 v6, 0x0

    const/16 v22, 0x0

    move-object/from16 v1, v25

    move-object v2, v12

    move-object/from16 v3, v20

    move-object/from16 v5, p2

    move-object v12, v7

    move/from16 v7, v22

    invoke-virtual/range {v1 .. v7}, Lj8/p0;->c(Lcom/honeyspace/sdk/source/PreferenceDataSource;Ljava/util/List;ILcom/honeyspace/sdk/database/field/DisplayType;ZZ)V

    :goto_2d
    invoke-virtual/range {p0 .. p0}, Lj8/h;->d()Z

    move-result v1

    if-eqz v1, :cond_50

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v8, v1, :cond_50

    const/4 v1, 0x1

    goto :goto_2e

    :cond_50
    const/4 v1, 0x0

    :goto_2e
    iget-object v2, v0, Lj8/h;->p:Lj8/c0;

    const-string v3, "itemBackup"

    if-eqz v2, :cond_5d

    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmm/f;

    iget-object v5, v12, Lj8/e1;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v4, v5, v1}, Lj8/c0;->c(Lmm/f;Ljava/util/ArrayList;Z)V

    iget-object v2, v0, Lj8/h;->p:Lj8/c0;

    if-eqz v2, :cond_5c

    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmm/f;

    iget-object v5, v12, Lj8/e1;->e:Ljava/util/ArrayList;

    invoke-virtual {v2, v4, v5, v1}, Lj8/c0;->b(Lmm/f;Ljava/util/ArrayList;Z)V

    if-eqz v1, :cond_53

    iget-object v2, v0, Lj8/h;->p:Lj8/c0;

    if-eqz v2, :cond_52

    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmm/f;

    iget-object v5, v12, Lj8/e1;->h:Ljava/util/ArrayList;

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v5, v6}, Lj8/c0;->c(Lmm/f;Ljava/util/ArrayList;Z)V

    iget-object v2, v0, Lj8/h;->p:Lj8/c0;

    if-eqz v2, :cond_51

    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmm/f;

    iget-object v5, v12, Lj8/e1;->i:Ljava/util/ArrayList;

    invoke-virtual {v2, v4, v5, v6}, Lj8/c0;->b(Lmm/f;Ljava/util/ArrayList;Z)V

    goto :goto_2f

    :cond_51
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_52
    const/4 v0, 0x0

    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_53
    :goto_2f
    sget-object v2, Lcom/honeyspace/common/di/HoneySpaceType;->HOME_ONLY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    if-ne v15, v2, :cond_54

    const/4 v2, 0x1

    const/4 v4, 0x0

    goto :goto_30

    :cond_54
    if-eqz v1, :cond_59

    iget-object v1, v0, Lj8/h;->o:Lj8/p0;

    if-eqz v1, :cond_58

    const/4 v2, 0x1

    invoke-virtual {v1, v10, v8, v2, v2}, Lj8/p0;->a(Lcom/honeyspace/common/di/HoneySpaceType;Lcom/honeyspace/sdk/database/field/DisplayType;ZZ)V

    iget-object v1, v0, Lj8/h;->p:Lj8/c0;

    if-eqz v1, :cond_57

    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmm/f;

    iget-object v5, v12, Lj8/e1;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, v4, v5, v2}, Lj8/c0;->a(Lmm/f;Ljava/util/ArrayList;Z)V

    iget-object v1, v0, Lj8/h;->o:Lj8/p0;

    if-eqz v1, :cond_56

    const/4 v4, 0x0

    invoke-virtual {v1, v10, v8, v2, v4}, Lj8/p0;->a(Lcom/honeyspace/common/di/HoneySpaceType;Lcom/honeyspace/sdk/database/field/DisplayType;ZZ)V

    iget-object v1, v0, Lj8/h;->p:Lj8/c0;

    if-eqz v1, :cond_55

    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmm/f;

    iget-object v5, v12, Lj8/e1;->j:Ljava/util/ArrayList;

    invoke-virtual {v1, v3, v5, v4}, Lj8/c0;->a(Lmm/f;Ljava/util/ArrayList;Z)V

    goto :goto_30

    :cond_55
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_56
    const/4 v0, 0x0

    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_57
    const/4 v0, 0x0

    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_58
    const/4 v0, 0x0

    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_59
    const/4 v2, 0x1

    iget-object v1, v0, Lj8/h;->o:Lj8/p0;

    if-eqz v1, :cond_5b

    const/4 v4, 0x0

    invoke-virtual {v1, v10, v8, v4, v4}, Lj8/p0;->a(Lcom/honeyspace/common/di/HoneySpaceType;Lcom/honeyspace/sdk/database/field/DisplayType;ZZ)V

    iget-object v1, v0, Lj8/h;->p:Lj8/c0;

    if-eqz v1, :cond_5a

    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmm/f;

    iget-object v5, v12, Lj8/e1;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, v3, v5, v4}, Lj8/c0;->a(Lmm/f;Ljava/util/ArrayList;Z)V

    :goto_30
    move v13, v14

    move-object/from16 v12, v21

    move-object/from16 v10, v24

    goto/16 :goto_28

    :cond_5a
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_5b
    const/4 v0, 0x0

    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5c
    const/4 v0, 0x0

    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5d
    const/4 v0, 0x0

    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5f
    const/4 v0, 0x0

    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_60
    const/4 v0, 0x0

    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_61
    const/4 v0, 0x0

    invoke-static {}, Luh/a;->k0()V

    throw v0

    :cond_62
    return-void

    :cond_63
    const/4 v0, 0x0

    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_64
    const/4 v0, 0x0

    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_65
    const/4 v0, 0x0

    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_66
    const/4 v0, 0x0

    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final b(Lcom/honeyspace/sdk/database/field/DisplayType;Lum/c;)Lcom/honeyspace/common/utils/BnrUtils$BnrResult;
    .locals 13

    iget-object v0, p0, Lj8/h;->e:Landroid/content/Context;

    const-string v1, "Error occurred while generate XML "

    const-string v2, "bnrResult"

    const-string v3, "Error occurred while generate XML : "

    const-string v4, "displayType"

    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object v5, v4

    invoke-direct/range {v5 .. v12}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;-><init>(IIJZILkotlin/jvm/internal/f;)V

    iput-object v4, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    sget-object v4, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    const-string v5, "/"

    iget-object v6, p0, Lj8/h;->i:Ljava/lang/String;

    const-string v7, "HomeStar"

    iget-object v8, p0, Lj8/h;->h:Ljava/lang/String;

    if-ne p1, v4, :cond_1

    invoke-static {v7, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Ljava/io/File;

    iget-wide v6, p0, Lj8/h;->q:J

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ".exml"

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/io/File;

    const-string v5, "/homescreen.exml"

    invoke-static {v8, v5}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {v7, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance v4, Ljava/io/File;

    iget-wide v6, p0, Lj8/h;->q:J

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "_front.exml"

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    new-instance v4, Ljava/io/File;

    const-string v5, "/homescreen_front.exml"

    invoke-static {v8, v5}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "backup file name : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v6, 0x1

    :try_start_0
    new-instance v7, Ljava/io/StringWriter;

    invoke-direct {v7}, Ljava/io/StringWriter;-><init>()V

    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v8

    new-instance v9, Lj8/p0;

    const-string v10, "serializer"

    invoke-static {v8, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v9, v0, v8}, Lj8/p0;-><init>(Landroid/content/Context;Lorg/xmlpull/v1/XmlSerializer;)V

    iput-object v9, p0, Lj8/h;->o:Lj8/p0;

    new-instance v9, Lj8/c0;

    invoke-direct {v9, v0, v8}, Lj8/c0;-><init>(Landroid/content/Context;Lorg/xmlpull/v1/XmlSerializer;)V

    iput-object v9, p0, Lj8/h;->p:Lj8/c0;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-interface {p2, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    move-object v9, p2

    check-cast v9, Ljava/io/OutputStream;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-interface {v8, v7}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/Writer;)V

    const-string v10, "UTF-8"

    sget-object v11, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v8, v10, v11}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    invoke-virtual {p0, v8, p1}, Lj8/h;->a(Lorg/xmlpull/v1/XmlSerializer;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    invoke-interface {v8}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    invoke-interface {v8}, Lorg/xmlpull/v1/XmlSerializer;->flush()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_4
    iget-object v8, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz v8, :cond_6

    invoke-virtual {v8, v6}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setResult(I)V

    iget-object v8, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz v8, :cond_5

    invoke-virtual {v8, v6}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setErrorCode(I)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    iget-object p1, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getResult()I

    move-result p1

    if-nez p1, :cond_3

    new-instance p1, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v7}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v7, "writer.toString()"

    invoke-static {v3, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v8, "UTF_8"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    const-string v7, "this as java.lang.String).getBytes(charset)"

    invoke-static {v3, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-direct {v3, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 p1, 0x2000

    new-array v7, p1, [B

    :goto_2
    const/4 v8, 0x0

    invoke-virtual {v3, v7, v8, p1}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v10

    const/4 v11, -0x1

    if-eq v10, v11, :cond_3

    invoke-virtual {v9, v7, v8, v10}, Ljava/io/OutputStream;->write([BII)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    :cond_3
    :try_start_5
    invoke-static {p2, v5}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    invoke-static {v0, v5}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_5
    .catch Ljava/security/GeneralSecurityException; {:try_start_6 .. :try_end_6} :catch_4
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    goto/16 :goto_3

    :cond_4
    :try_start_7
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_6
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :catchall_0
    move-exception p1

    :try_start_8
    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :catchall_1
    move-exception v3

    :try_start_9
    invoke-static {p2, p1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception p1

    :try_start_a
    throw p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :catchall_3
    move-exception p2

    :try_start_b
    invoke-static {v0, p1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_b} :catch_5
    .catch Ljava/security/GeneralSecurityException; {:try_start_b .. :try_end_b} :catch_4
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_b .. :try_end_b} :catch_2
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1

    :catch_1
    move-exception p1

    iget-object p2, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz p2, :cond_8

    invoke-virtual {p2, v6}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setResult(I)V

    iget-object p2, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz p2, :cond_7

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setErrorCode(I)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_7
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_8
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :catch_2
    move-exception p1

    iget-object p2, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz p2, :cond_a

    invoke-virtual {p2, v6}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setResult(I)V

    iget-object p2, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz p2, :cond_9

    invoke-virtual {p2, v6}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setErrorCode(I)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_9
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_a
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :catch_3
    move-exception p1

    iget-object p2, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz p2, :cond_c

    invoke-virtual {p2, v6}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setResult(I)V

    iget-object p2, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz p2, :cond_b

    invoke-virtual {p2, v6}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setErrorCode(I)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_3

    :cond_b
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_c
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :catch_4
    move-exception p1

    iget-object p2, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz p2, :cond_e

    invoke-virtual {p2, v6}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setResult(I)V

    iget-object p2, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz p2, :cond_d

    invoke-virtual {p2, v6}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setErrorCode(I)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_3

    :cond_d
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_e
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :catch_5
    move-exception p1

    iget-object p2, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz p2, :cond_13

    invoke-virtual {p2, v6}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setResult(I)V

    iget-object p2, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz p2, :cond_12

    invoke-virtual {p2, v6}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setErrorCode(I)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_3
    iget-object p1, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getFileLength()J

    move-result-wide v0

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v3

    long-to-int p2, v3

    int-to-long v3, p2

    add-long/2addr v0, v3

    invoke-virtual {p1, v0, v1}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setFileLength(J)V

    iget-object p1, p0, Lj8/h;->l:Ljava/util/List;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lmm/f;

    iget-object p2, p2, Lmm/f;->h:Ljava/lang/Object;

    check-cast p2, Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {p2}, Lf3/d0;->d()V

    goto :goto_4

    :cond_f
    iget-object p0, p0, Lj8/h;->k:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    if-eqz p0, :cond_10

    return-object p0

    :cond_10
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_11
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_12
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_13
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method

.method public final d()Z
    .locals 2

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lj8/h;->m:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getCoverMainSync()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-ne p0, v0, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    if-eqz p0, :cond_1

    move v1, v0

    :cond_1
    return v1
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lj8/h;->j:Ljava/lang/String;

    return-object p0
.end method
