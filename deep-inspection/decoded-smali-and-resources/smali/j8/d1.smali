.class public final Lj8/d1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Ljava/lang/String;

.field public final i:Lcom/honeyspace/data/db/SpaceDB;

.field public final j:Lcom/honeyspace/data/db/SpaceDB;

.field public final k:Ljava/util/List;

.field public l:Z

.field public final m:Lj8/g0;

.field public final n:Lj8/k;

.field public final o:Lj8/f1;

.field public final p:Lw8/h0;

.field public final q:Ljava/lang/String;

.field public final r:Lkotlinx/coroutines/CoroutineScope;

.field public s:Lmm/f;

.field public t:Ljava/lang/String;

.field public u:Ljava/lang/String;

.field public v:Ljava/lang/String;

.field public w:Ljava/util/List;

.field public x:I

.field public final y:Lmm/j;

.field public z:Lcom/honeyspace/common/di/HoneySpaceInfo;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj8/d1;->e:Landroid/content/Context;

    const-string v0, "SmartSwitchManager"

    iput-object v0, p0, Lj8/d1;->h:Ljava/lang/String;

    const-class v0, Lcom/honeyspace/data/db/SpaceDB;

    const-string v1, "OneUI.db"

    invoke-static {p1, v0, v1}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object v1

    invoke-virtual {v1}, Lf3/b0;->b()V

    invoke-virtual {v1}, Lf3/b0;->a()Lf3/d0;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/data/db/SpaceDB;

    iput-object v1, p0, Lj8/d1;->i:Lcom/honeyspace/data/db/SpaceDB;

    const-string v2, "HomeOnly.db"

    invoke-static {p1, v0, v2}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object v0

    invoke-virtual {v0}, Lf3/b0;->b()V

    invoke-virtual {v0}, Lf3/b0;->a()Lf3/d0;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/data/db/SpaceDB;

    iput-object v0, p0, Lj8/d1;->j:Lcom/honeyspace/data/db/SpaceDB;

    const/4 v2, 0x2

    new-array v2, v2, [Lcom/honeyspace/data/db/SpaceDB;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object v0, v2, v1

    invoke-static {v2}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lj8/d1;->k:Ljava/util/List;

    new-instance v0, Lj8/g0;

    invoke-direct {v0}, Lj8/g0;-><init>()V

    iput-object v0, p0, Lj8/d1;->m:Lj8/g0;

    new-instance v0, Lj8/k;

    invoke-direct {v0}, Lj8/k;-><init>()V

    iput-object v0, p0, Lj8/d1;->n:Lj8/k;

    new-instance v0, Lj8/f1;

    invoke-direct {v0}, Lj8/f1;-><init>()V

    iput-object v0, p0, Lj8/d1;->o:Lj8/f1;

    new-instance v0, Lw8/h0;

    invoke-direct {v0, p1}, Lw8/h0;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lj8/d1;->p:Lw8/h0;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "SmartSwitchBnr"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getDataDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    :cond_1
    iput-object v0, p0, Lj8/d1;->q:Ljava/lang/String;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    iput-object p1, p0, Lj8/d1;->r:Lkotlinx/coroutines/CoroutineScope;

    const-string p1, ""

    iput-object p1, p0, Lj8/d1;->t:Ljava/lang/String;

    iput-object p1, p0, Lj8/d1;->u:Ljava/lang/String;

    iput-object p1, p0, Lj8/d1;->v:Ljava/lang/String;

    sget-object p1, Lnm/o;->e:Lnm/o;

    iput-object p1, p0, Lj8/d1;->w:Ljava/util/List;

    new-instance p1, Lg1/y;

    const/16 v0, 0x13

    invoke-direct {p1, v0, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lj8/d1;->y:Lmm/j;

    return-void
.end method

.method public static d(Lcom/honeyspace/data/db/SpaceDB;Lcom/honeyspace/sdk/database/field/ItemType;Lcom/honeyspace/sdk/database/field/DisplayType;)I
    .locals 10

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lw8/d;->f(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    invoke-virtual {v1, v0, p2}, Lw8/d;->j(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, p2}, Lw8/d;->f(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result p2

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    invoke-virtual {v1}, Lw8/d;->d()Ljava/util/ArrayList;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v6

    if-ne v6, p1, :cond_1

    goto :goto_1

    :cond_1
    move v4, v5

    :goto_1
    if-eqz v4, :cond_0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v1, v5

    :cond_3
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v3

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v6, v7, :cond_9

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v6

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v7

    invoke-virtual {v6, v7}, Lw8/d;->h(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v7

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v7, v8, :cond_9

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v8

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v9

    if-ne v8, v9, :cond_6

    move v8, v4

    goto :goto_3

    :cond_6
    move v8, v5

    :goto_3
    if-eqz v8, :cond_5

    move v7, v4

    goto :goto_5

    :cond_7
    :goto_4
    move v7, v5

    :goto_5
    if-eqz v7, :cond_8

    add-int/lit8 v1, v1, 0x1

    :cond_8
    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v6

    if-ne p2, v6, :cond_9

    add-int/lit8 v1, v1, 0x1

    :cond_9
    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v2

    sget-object v6, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v2, v6, :cond_3

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_a

    goto :goto_7

    :cond_a
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v6

    if-ne v6, v3, :cond_c

    move v6, v4

    goto :goto_6

    :cond_c
    move v6, v5

    :goto_6
    if-eqz v6, :cond_b

    move v2, v4

    goto :goto_8

    :cond_d
    :goto_7
    move v2, v5

    :goto_8
    if-eqz v2, :cond_e

    add-int/lit8 v1, v1, 0x1

    :cond_e
    if-ne v3, p2, :cond_3

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    :cond_f
    return v1
.end method


# virtual methods
.method public final a(ZLandroid/content/Intent;Lcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v0, p3

    sget-object v3, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v3}, Lcom/honeyspace/common/utils/BnrUtils;->onPrepared()V

    sget-object v4, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v5, v1, Lj8/d1;->o:Lj8/f1;

    iget-object v6, v1, Lj8/d1;->q:Ljava/lang/String;

    if-ne v0, v4, :cond_0

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lj8/f1;->a(Ljava/io/File;)V

    :cond_0
    new-instance v7, Lj8/h;

    const-string v8, "path"

    invoke-static {v6, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v8, v1, Lj8/d1;->v:Ljava/lang/String;

    iget-object v9, v1, Lj8/d1;->e:Landroid/content/Context;

    invoke-direct {v7, v9, v6, v8}, Lj8/h;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v8, Lj8/c1;

    const/4 v10, 0x0

    invoke-direct {v8, v1, v10}, Lj8/c1;-><init>(Lj8/d1;I)V

    invoke-virtual {v7, v0, v8}, Lj8/h;->b(Lcom/honeyspace/sdk/database/field/DisplayType;Lum/c;)Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    move-result-object v7

    sget-object v8, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v8}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v8

    const-string v11, ", errorCode : "

    const-string v12, "backupComplete result : "

    if-eqz v8, :cond_1

    if-ne v0, v4, :cond_1

    invoke-virtual {v7}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getResult()I

    move-result v0

    invoke-virtual {v7}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getErrorCode()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/honeyspace/common/utils/BnrUtils;->onCompleted()V

    return-void

    :cond_1
    iget-object v0, v1, Lj8/d1;->v:Ljava/lang/String;

    const-string v3, "SmartSwitch"

    invoke-static {v0, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_5

    iget-object v0, v1, Lj8/d1;->w:Ljava/util/List;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, "backup pathUris : "

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v1, Lj8/d1;->w:Ljava/util/List;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lj8/f1;->d(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v0, v3, :cond_2

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4

    array-length v4, v0

    move v8, v10

    :goto_0
    if-ge v8, v4, :cond_4

    aget-object v13, v0, v8

    iget-object v14, v1, Lj8/d1;->p:Lw8/h0;

    invoke-virtual {v14, v2}, Lw8/h0;->t(Landroid/content/Intent;)Ljava/util/ArrayList;

    move-result-object v15

    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_3

    invoke-virtual {v15, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/net/Uri;

    invoke-virtual {v14, v15, v13}, Lw8/h0;->j(Landroid/net/Uri;Ljava/io/File;)I

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v4, "copy can not find dstUri"

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    move v10, v3

    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, "Fail to copy backup file to [$], intent["

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "], "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    if-nez v10, :cond_5

    invoke-virtual {v7, v3}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setResult(I)V

    const/4 v0, 0x6

    invoke-virtual {v7, v0}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setErrorCode(I)V

    :cond_5
    move/from16 v2, p1

    invoke-virtual {v1, v7, v3, v2}, Lj8/d1;->b(Lcom/honeyspace/common/utils/BnrUtils$BnrResult;ZZ)Landroid/content/Intent;

    move-result-object v0

    const-string v2, "EXPORT_SESSION_TIME"

    iget-object v3, v1, Lj8/d1;->u:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v2, "createBroadcastIntent(re\u2026    sessionTime\n        )"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "com.wssnps.permission.COM_WSSNPS"

    invoke-virtual {v9, v0, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    iget-boolean v0, v1, Lj8/d1;->l:Z

    if-nez v0, :cond_6

    invoke-virtual {v5, v6}, Lj8/f1;->b(Ljava/lang/String;)V

    :cond_6
    invoke-virtual {v7}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getResult()I

    move-result v0

    invoke-virtual {v7}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getErrorCode()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/BnrUtils;->onCompleted()V

    return-void
.end method

.method public final b(Lcom/honeyspace/common/utils/BnrUtils$BnrResult;ZZ)Landroid/content/Intent;
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const/4 v1, 0x1

    if-ne p2, v1, :cond_1

    if-eqz p3, :cond_0

    const-string p2, "com.samsung.knox.securefolder.RESPONSE_BACKUP_HOMESCREEN_LAYOUT"

    goto :goto_0

    :cond_0
    const-string p2, "com.sec.android.intent.action.RESPONSE_BACKUP_HOMELAYOUT"

    goto :goto_0

    :cond_1
    if-nez p2, :cond_3

    if-eqz p3, :cond_2

    const-string p2, "com.samsung.knox.securefolder.RESPONSE_RESTORE_HOMESCREEN_LAYOUT"

    goto :goto_0

    :cond_2
    const-string p2, "com.sec.android.intent.action.RESPONSE_RESTORE_HOMELAYOUT"

    :goto_0
    invoke-direct {v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getResult()I

    move-result p2

    const-string p3, "RESULT"

    invoke-virtual {v0, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p2

    const-string p3, "ERR_CODE"

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getErrorCode()I

    move-result v0

    invoke-virtual {p2, p3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p2

    const-string p3, "REQ_SIZE"

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getFileLength()J

    move-result-wide v0

    invoke-virtual {p2, p3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "SOURCE"

    iget-object p0, p0, Lj8/d1;->v:Ljava/lang/String;

    invoke-virtual {p1, p2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    const-string p1, "Intent(\n            when\u2026utExtra(\"SOURCE\", source)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :cond_3
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0
.end method

.method public final c(Lcom/honeyspace/sdk/database/field/ItemType;Lcom/honeyspace/sdk/database/field/DisplayType;)I
    .locals 9

    iget-object p0, p0, Lj8/d1;->i:Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lw8/d;->f(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    invoke-virtual {v1, v0, p2}, Lw8/d;->j(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v0

    invoke-virtual {v0}, Lw8/d;->d()Ljava/util/ArrayList;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v5

    if-ne v5, p1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v0, v4

    :cond_3
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v5, v6, :cond_8

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v5

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v6

    invoke-virtual {v5, v6}, Lw8/d;->h(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v6, v7, :cond_8

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v7

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v8

    if-ne v7, v8, :cond_6

    move v7, v3

    goto :goto_3

    :cond_6
    move v7, v4

    :goto_3
    if-eqz v7, :cond_5

    move v5, v3

    goto :goto_5

    :cond_7
    :goto_4
    move v5, v4

    :goto_5
    if-eqz v5, :cond_8

    add-int/lit8 v0, v0, 0x1

    :cond_8
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v1

    sget-object v5, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v1, v5, :cond_3

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_7

    :cond_9
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v5

    if-ne v5, v2, :cond_b

    move v5, v3

    goto :goto_6

    :cond_b
    move v5, v4

    :goto_6
    if-eqz v5, :cond_a

    move v1, v3

    goto :goto_8

    :cond_c
    :goto_7
    move v1, v4

    :goto_8
    if-eqz v1, :cond_3

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    :cond_d
    return v0
.end method

.method public final e()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lj8/d1;->y:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method

.method public final f(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 13

    sget-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {p0, v0, p2}, Lj8/d1;->c(Lcom/honeyspace/sdk/database/field/ItemType;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v4

    sget-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {p0, v0, p2}, Lj8/d1;->c(Lcom/honeyspace/sdk/database/field/ItemType;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result p2

    invoke-virtual {p0}, Lj8/d1;->e()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    const-string v3, "0030"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x18

    const/4 v8, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    invoke-virtual {p0}, Lj8/d1;->e()Lcom/honeyspace/common/log/SALogging;

    move-result-object v5

    const-string v7, "0031"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x18

    const/4 v12, 0x0

    move-object v6, p1

    move v8, p2

    invoke-static/range {v5 .. v12}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    return-void
.end method

.method public final g(ZLandroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    if-eqz p1, :cond_0

    iget-object v2, v0, Lj8/d1;->j:Lcom/honeyspace/data/db/SpaceDB;

    goto :goto_0

    :cond_0
    iget-object v2, v0, Lj8/d1;->i:Lcom/honeyspace/data/db/SpaceDB;

    :goto_0
    sget-object v3, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-static {v2, v3, v1}, Lj8/d1;->d(Lcom/honeyspace/data/db/SpaceDB;Lcom/honeyspace/sdk/database/field/ItemType;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v7

    sget-object v3, Lcom/honeyspace/sdk/database/field/ItemType;->SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-static {v2, v3, v1}, Lj8/d1;->d(Lcom/honeyspace/data/db/SpaceDB;Lcom/honeyspace/sdk/database/field/ItemType;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v3

    sget-object v4, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-static {v2, v4, v1}, Lj8/d1;->d(Lcom/honeyspace/data/db/SpaceDB;Lcom/honeyspace/sdk/database/field/ItemType;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v12

    sget-object v4, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-static {v2, v4, v1}, Lj8/d1;->d(Lcom/honeyspace/data/db/SpaceDB;Lcom/honeyspace/sdk/database/field/ItemType;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v16

    sget-object v4, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-static {v2, v4, v1}, Lj8/d1;->d(Lcom/honeyspace/data/db/SpaceDB;Lcom/honeyspace/sdk/database/field/ItemType;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lj8/d1;->e()Lcom/honeyspace/common/log/SALogging;

    move-result-object v4

    if-eqz p1, :cond_1

    const-string v2, "0326"

    goto :goto_1

    :cond_1
    const-string v2, "0026"

    :goto_1
    move-object v6, v2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x18

    const/4 v11, 0x0

    move-object/from16 v5, p2

    invoke-static/range {v4 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lj8/d1;->e()Lcom/honeyspace/common/log/SALogging;

    move-result-object v17

    if-eqz p1, :cond_2

    const-string v2, "0328"

    goto :goto_2

    :cond_2
    const-string v2, "0028"

    :goto_2
    move-object/from16 v19, v2

    add-int v20, v3, v12

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x18

    const/16 v24, 0x0

    move-object/from16 v18, p2

    invoke-static/range {v17 .. v24}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lj8/d1;->e()Lcom/honeyspace/common/log/SALogging;

    move-result-object v13

    if-eqz p1, :cond_3

    const-string v2, "0327"

    goto :goto_3

    :cond_3
    const-string v2, "0027"

    :goto_3
    move-object v15, v2

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x18

    const/16 v20, 0x0

    move-object/from16 v14, p2

    invoke-static/range {v13 .. v20}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lj8/d1;->e()Lcom/honeyspace/common/log/SALogging;

    move-result-object v17

    if-eqz p1, :cond_4

    const-string v0, "0329"

    goto :goto_4

    :cond_4
    const-string v0, "0029"

    :goto_4
    move-object/from16 v19, v0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x18

    const/16 v24, 0x0

    move-object/from16 v18, p2

    move/from16 v20, v1

    invoke-static/range {v17 .. v24}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lj8/d1;->h:Ljava/lang/String;

    return-object p0
.end method
