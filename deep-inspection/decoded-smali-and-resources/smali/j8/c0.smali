.class public final Lj8/c0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public dataSources:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/PreferenceDataSource;",
            ">;>;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Lorg/xmlpull/v1/XmlSerializer;

.field public final h:Ljava/lang/String;

.field public i:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final j:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lj8/c0;->e:Lorg/xmlpull/v1/XmlSerializer;

    const-string p2, "ItemBackup"

    iput-object p2, p0, Lj8/c0;->h:Ljava/lang/String;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lj8/c0;->j:Lmm/j;

    sget-object p2, Ldagger/hilt/android/EntryPointAccessors;->INSTANCE:Ldagger/hilt/android/EntryPointAccessors;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "context.applicationContext"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-class p2, Lj8/a0;

    invoke-static {p1, p2}, Ldagger/hilt/android/EntryPointAccessors;->fromApplication(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj8/a0;

    check-cast p1, Lgl/t;

    invoke-virtual {p1}, Lgl/t;->l0()Lq7/i0;

    move-result-object p1

    iput-object p1, p0, Lj8/c0;->dataSources:Ljava/util/Map;

    return-void
.end method

.method public static d(Ljava/lang/String;)Lmm/f;
    .locals 2

    const-string v0, ""

    if-nez p0, :cond_0

    new-instance p0, Lmm/f;

    invoke-direct {p0, v0, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_0
    invoke-static {p0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object p0

    if-eqz p0, :cond_1

    new-instance v0, Lmm/f;

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    new-instance p0, Lmm/f;

    invoke-direct {p0, v0, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v0, p0

    :goto_0
    return-object v0
.end method

.method public static synthetic h(Lj8/c0;Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V
    .locals 7

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Lj8/c0;->i(Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IIZZ)V

    return-void
.end method


# virtual methods
.method public final a(Lmm/f;Ljava/util/ArrayList;Z)V
    .locals 17

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, p3

    const-string v0, "dbPair"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "items"

    move-object/from16 v9, p2

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v7, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/common/di/HoneySpaceType;

    sget-object v1, Lj8/b0;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v10, 0x3

    const/4 v11, 0x1

    if-eq v0, v11, :cond_1

    if-eq v0, v10, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    const-string v0, "appOrder_easy"

    goto :goto_0

    :cond_1
    const-string v0, "appOrder"

    :goto_0
    if-eqz v8, :cond_2

    const-string v1, "_full_sync_backup"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    move-object v12, v0

    iget-object v13, v6, Lj8/c0;->e:Lorg/xmlpull/v1/XmlSerializer;

    const-string v14, "\n"

    invoke-interface {v13, v14}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v15, 0x0

    invoke-interface {v13, v15, v12}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lj8/z;

    iget-object v4, v3, Lj8/z;->a:Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/database/field/HiddenType;->XML:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-ne v4, v5, :cond_5

    iget-object v3, v3, Lj8/z;->a:Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/database/field/HiddenType;->TSS:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-eq v3, v4, :cond_4

    goto :goto_2

    :cond_4
    const/4 v3, 0x0

    goto :goto_3

    :cond_5
    :goto_2
    move v3, v11

    :goto_3
    if-eqz v3, :cond_3

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_4
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj8/z;

    iget-object v2, v0, Lj8/z;->a:Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v1

    sget-object v3, Lj8/b0;->b:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v3, v1

    if-eq v1, v11, :cond_8

    const/4 v3, 0x7

    if-eq v1, v3, :cond_7

    goto :goto_4

    :cond_7
    iget-object v1, v7, Lmm/f;->h:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/data/db/SpaceDB;

    iget v3, v0, Lj8/z;->b:I

    const/4 v4, 0x3

    move-object/from16 v0, p0

    move/from16 v5, p3

    invoke-virtual/range {v0 .. v5}, Lj8/c0;->g(Lcom/honeyspace/data/db/SpaceDB;Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V

    goto :goto_4

    :cond_8
    iget v0, v0, Lj8/z;->b:I

    invoke-virtual {v6, v2, v0, v10, v8}, Lj8/c0;->e(Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V

    goto :goto_4

    :cond_9
    invoke-interface {v13, v14}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v13, v15, v12}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v13, v14}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "backupApplistItems:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", fullSyncPostFix:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final b(Lmm/f;Ljava/util/ArrayList;Z)V
    .locals 18

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p3

    const-string v0, "dbPair"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "items"

    move-object/from16 v10, p2

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v8, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/common/di/HoneySpaceType;

    sget-object v1, Lj8/b0;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const-string v1, "dataSources"

    const/4 v11, 0x0

    const/4 v12, 0x3

    const/4 v13, 0x2

    const-string v2, "Required value was null."

    const-string v3, "requireNotNull(\n        \u2026]\n                ).get()"

    const/4 v14, 0x1

    if-eq v0, v14, :cond_6

    if-eq v0, v13, :cond_3

    if-eq v0, v12, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, v7, Lj8/c0;->dataSources:Ljava/util/Map;

    if-eqz v0, :cond_2

    const-string v1, "Easy"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    check-cast v0, Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v0, v7, Lj8/c0;->i:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const-string v0, "hotseat_easy"

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v11

    :cond_3
    iget-object v0, v7, Lj8/c0;->dataSources:Ljava/util/Map;

    if-eqz v0, :cond_5

    const-string v1, "HomeOnly"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    check-cast v0, Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v0, v7, Lj8/c0;->i:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const-string v0, "hotseat_homeOnly"

    goto :goto_0

    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v11

    :cond_6
    iget-object v0, v7, Lj8/c0;->dataSources:Ljava/util/Map;

    if-eqz v0, :cond_18

    const-string v1, "OneUI"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_17

    check-cast v0, Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v0, v7, Lj8/c0;->i:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const-string v0, "hotseat"

    :goto_0
    if-eqz v9, :cond_7

    const-string v1, "_full_sync_backup"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_7
    move-object v15, v0

    iget-object v6, v7, Lj8/c0;->e:Lorg/xmlpull/v1/XmlSerializer;

    const-string v5, "\n"

    invoke-interface {v6, v5}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v6, v11, v15}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v16, 0x0

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/database/field/HiddenType;->XML:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-eq v3, v4, :cond_9

    move/from16 v16, v14

    :cond_9
    if-eqz v16, :cond_8

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_a
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_2
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v1, Lj8/b0;->b:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    if-eq v0, v14, :cond_f

    if-eq v0, v13, :cond_e

    if-eq v0, v12, :cond_d

    const/4 v1, 0x4

    if-eq v0, v1, :cond_c

    const/4 v1, 0x7

    if-eq v0, v1, :cond_b

    move-object v12, v5

    goto :goto_3

    :cond_b
    iget-object v0, v8, Lmm/f;->h:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v3

    const/4 v4, 0x2

    move-object/from16 v0, p0

    move-object v12, v5

    move/from16 v5, p3

    invoke-virtual/range {v0 .. v5}, Lj8/c0;->g(Lcom/honeyspace/data/db/SpaceDB;Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V

    :goto_3
    move-object v14, v6

    goto :goto_4

    :cond_c
    move-object v12, v5

    const-string v1, "multiPairApps"

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v3

    const/4 v5, 0x1

    const/4 v4, 0x2

    move-object/from16 v0, p0

    move-object v14, v6

    move/from16 v6, p3

    invoke-virtual/range {v0 .. v6}, Lj8/c0;->i(Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IIZZ)V

    goto :goto_4

    :cond_d
    move-object v12, v5

    move-object v14, v6

    const-string v1, "deepshortcut"

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v3

    const/4 v4, 0x2

    move-object/from16 v0, p0

    move/from16 v5, p3

    invoke-static/range {v0 .. v5}, Lj8/c0;->h(Lj8/c0;Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V

    goto :goto_4

    :cond_e
    move-object v12, v5

    move-object v14, v6

    const-string v1, "shortcut"

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v3

    const/4 v4, 0x2

    move-object/from16 v0, p0

    move/from16 v5, p3

    invoke-static/range {v0 .. v5}, Lj8/c0;->h(Lj8/c0;Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V

    goto :goto_4

    :cond_f
    move-object v12, v5

    move-object v14, v6

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v0

    invoke-virtual {v7, v2, v0, v13, v9}, Lj8/c0;->e(Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V

    :goto_4
    move-object v5, v12

    move-object v6, v14

    const/4 v12, 0x3

    const/4 v14, 0x1

    goto :goto_2

    :cond_10
    move-object v12, v5

    move-object v14, v6

    iget-object v0, v7, Lj8/c0;->i:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getAppsButton()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v9, :cond_11

    const-string v1, "appsbutton_full_sync_backup"

    goto :goto_5

    :cond_11
    const-string v1, "appsbutton"

    :goto_5
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_12
    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_14

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/database/field/HiddenType;->XML:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-eq v5, v6, :cond_13

    const/4 v5, 0x1

    goto :goto_7

    :cond_13
    move/from16 v5, v16

    :goto_7
    if-eqz v5, :cond_12

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_14
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-eqz v0, :cond_15

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "backupAppsButton : "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v14, v12}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v14, v11, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v0, "screen"

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v14, v11, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v14, v11, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_15
    invoke-interface {v14, v12}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v14, v11, v15}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v14, v12}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "backupHotseatItems:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", fullSyncPostFix:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_16
    const-string v0, "preference"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v11

    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_18
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v11
.end method

.method public final c(Lmm/f;Ljava/util/ArrayList;Z)V
    .locals 17

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p3

    const-string v0, "dbPair"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "items"

    move-object/from16 v10, p2

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v8, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/common/di/HoneySpaceType;

    sget-object v1, Lj8/b0;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v11, 0x1

    if-eq v0, v11, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    const-string v0, "home_easy"

    goto :goto_0

    :cond_1
    const-string v0, "homeOnly"

    goto :goto_0

    :cond_2
    const-string v0, "home"

    :goto_0
    if-eqz v9, :cond_3

    const-string v1, "_full_sync_backup"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_3
    move-object v12, v0

    iget-object v13, v7, Lj8/c0;->e:Lorg/xmlpull/v1/XmlSerializer;

    const-string v14, "\n"

    invoke-interface {v13, v14}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v15, 0x0

    invoke-interface {v13, v15, v12}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lj8/z;

    iget-object v3, v3, Lj8/z;->a:Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/database/field/HiddenType;->XML:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-eq v3, v4, :cond_5

    move v3, v11

    goto :goto_2

    :cond_5
    const/4 v3, 0x0

    :goto_2
    if-eqz v3, :cond_4

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_3
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj8/z;

    iget-object v3, v0, Lj8/z;->a:Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v1

    sget-object v2, Lj8/b0;->b:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v2, v1

    iget-object v2, v8, Lmm/f;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    move-object v1, v2

    check-cast v1, Lcom/honeyspace/data/db/SpaceDB;

    iget v4, v0, Lj8/z;->b:I

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-object v2, v3

    move v3, v4

    move v4, v5

    move/from16 v5, p3

    invoke-virtual/range {v0 .. v5}, Lj8/c0;->g(Lcom/honeyspace/data/db/SpaceDB;Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V

    goto :goto_3

    :pswitch_1
    move-object v1, v2

    check-cast v1, Lcom/honeyspace/data/db/SpaceDB;

    const-string v2, "stackedwidget"

    iget v4, v0, Lj8/z;->b:I

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move/from16 v6, p3

    invoke-virtual/range {v0 .. v6}, Lj8/c0;->j(Lcom/honeyspace/data/db/SpaceDB;Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IZZ)V

    goto :goto_3

    :pswitch_2
    move-object v1, v2

    check-cast v1, Lcom/honeyspace/data/db/SpaceDB;

    const-string v2, "appwidget"

    iget v4, v0, Lj8/z;->b:I

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move/from16 v6, p3

    invoke-virtual/range {v0 .. v6}, Lj8/c0;->j(Lcom/honeyspace/data/db/SpaceDB;Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IZZ)V

    goto :goto_3

    :pswitch_3
    const-string v1, "multiPairApps"

    iget v4, v0, Lj8/z;->b:I

    const/4 v5, 0x1

    const/4 v6, 0x1

    move-object/from16 v0, p0

    move-object v2, v3

    move v3, v4

    move v4, v6

    move/from16 v6, p3

    invoke-virtual/range {v0 .. v6}, Lj8/c0;->i(Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IIZZ)V

    goto :goto_3

    :pswitch_4
    const-string v1, "deepshortcut"

    iget v4, v0, Lj8/z;->b:I

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-object v2, v3

    move v3, v4

    move v4, v5

    move/from16 v5, p3

    invoke-static/range {v0 .. v5}, Lj8/c0;->h(Lj8/c0;Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V

    goto :goto_3

    :pswitch_5
    const-string v1, "shortcut"

    iget v4, v0, Lj8/z;->b:I

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-object v2, v3

    move v3, v4

    move v4, v5

    move/from16 v5, p3

    invoke-static/range {v0 .. v5}, Lj8/c0;->h(Lj8/c0;Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V

    goto/16 :goto_3

    :pswitch_6
    iget v0, v0, Lj8/z;->b:I

    invoke-virtual {v7, v3, v0, v11, v9}, Lj8/c0;->e(Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V

    goto/16 :goto_3

    :cond_7
    invoke-interface {v13, v14}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v13, v15, v12}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v13, v14}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "backupWorkspaceItems:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", fullSyncPostFix:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final e(Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V
    .locals 4

    if-eqz p4, :cond_0

    const-string p4, "favorite_full_sync_backup"

    goto :goto_0

    :cond_0
    const-string p4, "favorite"

    :goto_0
    iget-object v0, p0, Lj8/c0;->e:Lorg/xmlpull/v1/XmlSerializer;

    const-string v1, "\n"

    invoke-interface {v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p4}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v2, "screen"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, v1, v2, p2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 p2, 0x1

    if-ne p3, p2, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v2, "x"

    invoke-virtual {p0, v2, p2}, Lj8/c0;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v2, "y"

    invoke-virtual {p0, v2, p2}, Lj8/c0;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lj8/c0;->d(Ljava/lang/String;)Lmm/f;

    move-result-object p2

    iget-object v2, p2, Lmm/f;->e:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    const-string v3, "packageName"

    invoke-virtual {p0, v3, v2}, Lj8/c0;->f(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p2, Lmm/f;->h:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    const-string v2, "className"

    invoke-virtual {p0, v2, p2}, Lj8/c0;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x3

    if-ne p3, p0, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/field/HiddenType;->getValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "hidden"

    invoke-interface {v0, v1, p1, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_2
    invoke-interface {v0, v1, p4}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public final f(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_2

    return-void

    :cond_2
    iget-object p0, p0, Lj8/c0;->e:Lorg/xmlpull/v1/XmlSerializer;

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1, p2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public final g(Lcom/honeyspace/data/db/SpaceDB;Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V
    .locals 15

    move-object v7, p0

    move/from16 v8, p5

    if-eqz v8, :cond_0

    const-string v0, "folder_full_sync_backup"

    goto :goto_0

    :cond_0
    const-string v0, "folder"

    :goto_0
    move-object v9, v0

    iget-object v10, v7, Lj8/c0;->e:Lorg/xmlpull/v1/XmlSerializer;

    const-string v11, "\n"

    invoke-interface {v10, v11}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v12, 0x0

    invoke-interface {v10, v12, v9}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v0, "screen"

    invoke-static/range {p3 .. p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v10, v12, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v13, 0x1

    move/from16 v0, p4

    if-ne v0, v13, :cond_1

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "x"

    invoke-interface {v10, v12, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "y"

    invoke-interface {v10, v12, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_1
    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {p0, v1, v0}, Lj8/c0;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getOptions()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "options"

    invoke-interface {v10, v12, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getColor()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "color"

    invoke-interface {v10, v12, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v0

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lw8/d;->g(I)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_1
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v1, Lj8/b0;->b:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x4

    if-eq v0, v13, :cond_5

    const/4 v3, 0x2

    if-eq v0, v3, :cond_4

    const/4 v3, 0x3

    if-eq v0, v3, :cond_3

    if-eq v0, v1, :cond_2

    goto :goto_1

    :cond_2
    const-string v1, "multiPairApps"

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v3

    const/4 v5, 0x1

    const/4 v4, 0x4

    move-object v0, p0

    move/from16 v6, p5

    invoke-virtual/range {v0 .. v6}, Lj8/c0;->i(Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IIZZ)V

    goto :goto_1

    :cond_3
    const-string v1, "deepshortcut"

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v3

    const/4 v5, 0x0

    const/4 v4, 0x4

    move-object v0, p0

    move/from16 v6, p5

    invoke-virtual/range {v0 .. v6}, Lj8/c0;->i(Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IIZZ)V

    goto :goto_1

    :cond_4
    const-string v1, "shortcut"

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v3

    const/4 v5, 0x0

    const/4 v4, 0x4

    move-object v0, p0

    move/from16 v6, p5

    invoke-virtual/range {v0 .. v6}, Lj8/c0;->i(Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IIZZ)V

    goto :goto_1

    :cond_5
    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v0

    invoke-virtual {p0, v2, v0, v1, v8}, Lj8/c0;->e(Lcom/honeyspace/sdk/database/entity/ItemData;IIZ)V

    goto :goto_1

    :cond_6
    invoke-interface {v10, v11}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v10, v12, v9}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lj8/c0;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final i(Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IIZZ)V
    .locals 6

    const-string v0, "deepshortcut"

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    :try_start_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    sget-object v3, Lcom/honeyspace/sdk/source/entity/ShortcutKey;->Companion:Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;

    const-string v4, "shortcutIntent"

    invoke-static {v0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;->getShortcutKey(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/honeyspace/sdk/source/entity/ShortcutKey;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v3, p0, Lj8/c0;->j:Lmm/j;

    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-interface {v3, v0}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->getShortcutInfo(Lcom/honeyspace/sdk/source/entity/ShortcutKey;)Landroid/content/pm/ShortcutInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "shortcutInfo is disabled"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :catch_0
    const-string v0, "invalid shortcut intent"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_0
    move v0, v2

    :goto_1
    if-eqz v0, :cond_2

    return-void

    :cond_2
    if-eqz p6, :cond_3

    const-string p6, "_full_sync_backup"

    invoke-virtual {p1, p6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_3
    iget-object p6, p0, Lj8/c0;->e:Lorg/xmlpull/v1/XmlSerializer;

    const-string v0, "\n"

    invoke-interface {p6, v0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v0, 0x0

    invoke-interface {p6, v0, p1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v3, "screen"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p6, v0, v3, p3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    if-ne p4, v2, :cond_4

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    const-string p4, "x"

    invoke-virtual {p0, p4, p3}, Lj8/c0;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    const-string p4, "y"

    invoke-virtual {p0, p4, p3}, Lj8/c0;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const/4 p3, 0x2

    if-nez p5, :cond_5

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object p4

    const-string v3, "title"

    invoke-virtual {p0, v3, p4}, Lj8/c0;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object p4

    if-eqz p4, :cond_5

    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x64

    invoke-virtual {p4, v4, v5, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p4

    const-string v3, "outputStream.toByteArray()"

    invoke-static {p4, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p4, p3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p4

    const-string v3, "icon"

    invoke-virtual {p0, v3, p4}, Lj8/c0;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object p4

    if-eqz p4, :cond_7

    if-eqz p5, :cond_8

    const-string p5, ";"

    filled-new-array {p5}, [Ljava/lang/String;

    move-result-object p5

    invoke-static {p4, p5}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p5

    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result p5

    if-ne p5, p3, :cond_6

    move v1, v2

    :cond_6
    if-eqz v1, :cond_8

    const-string p3, "2;3;0.5;0.5;"

    invoke-virtual {p3, p4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    const-string p3, "StringBuilder().append(L\u2026)\n            .toString()"

    invoke-static {p4, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    move-object p4, v0

    :cond_8
    :goto_2
    const-string p3, "uri"

    invoke-virtual {p0, p3, p4}, Lj8/c0;->f(Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "iconPackage"

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIconPackage()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p3, p4}, Lj8/c0;->f(Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "iconResource"

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIconResource()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p3, p2}, Lj8/c0;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p6, v0, p1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public final j(Lcom/honeyspace/data/db/SpaceDB;Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;IZZ)V
    .locals 64

    if-eqz p6, :cond_0

    const-string v0, "_full_sync_backup"

    move-object/from16 v1, p2

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object/from16 v1, p2

    move-object v0, v1

    :goto_0
    move-object/from16 v1, p0

    iget-object v1, v1, Lj8/c0;->e:Lorg/xmlpull/v1/XmlSerializer;

    const-string v2, "\n"

    invoke-interface {v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v3, 0x0

    invoke-interface {v1, v3, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-static/range {p4 .. p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "screen"

    invoke-interface {v1, v3, v5, v4}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string v6, "x"

    invoke-interface {v1, v3, v6, v4}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string v6, "y"

    invoke-interface {v1, v3, v6, v4}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanX()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string v6, "spanX"

    invoke-interface {v1, v3, v6, v4}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanY()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string v7, "spanY"

    invoke-interface {v1, v3, v7, v4}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v4, "appWidgetID"

    const-string v8, "className"

    const-string v9, "packageName"

    if-eqz p5, :cond_c

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getOptions()I

    move-result v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    const-string v11, "options"

    invoke-interface {v1, v3, v11, v10}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v10

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v12

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v13, 0x1

    const-string v14, "SELECT * FROM item WHERE container_type = 2 and container_id = ? ORDER BY rank"

    invoke-static {v13, v14}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v14

    move-object/from16 p2, v4

    int-to-long v3, v12

    invoke-virtual {v14, v13, v3, v4}, Lf3/l0;->x(IJ)V

    iget-object v3, v10, Lw8/d;->a:Ljava/lang/Object;

    check-cast v3, Lf3/d0;

    invoke-virtual {v3}, Lf3/d0;->b()V

    iget-object v3, v10, Lw8/d;->a:Ljava/lang/Object;

    check-cast v3, Lf3/d0;

    invoke-static {v3, v14}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v3

    :try_start_0
    const-string v4, "id"

    invoke-static {v3, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v12, "type"

    invoke-static {v3, v12}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "title"

    invoke-static {v3, v13}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v15, "intent"

    invoke-static {v3, v15}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    move-object/from16 p6, v0

    const-string v0, "component"

    invoke-static {v3, v0}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    move-object/from16 p4, v8

    const-string v8, "app_widget_id"

    invoke-static {v3, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    move-object/from16 v16, v9

    const-string v9, "icon"

    invoke-static {v3, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    move-object/from16 v17, v5

    const-string v5, "icon_package"

    invoke-static {v3, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    move-object/from16 v18, v1

    const-string v1, "icon_resource"

    invoke-static {v3, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    invoke-static {v3, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    move-object/from16 v19, v2

    const-string v2, "color"

    invoke-static {v3, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 p1, v14

    :try_start_1
    const-string v14, "profile_id"

    invoke-static {v3, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    move/from16 p3, v14

    const-string v14, "restored"

    invoke-static {v3, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    move/from16 p5, v14

    const-string v14, "hidden"

    invoke-static {v3, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    move/from16 v20, v14

    invoke-static {v3, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    move-object/from16 v21, v6

    invoke-static {v3, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    move-object/from16 v22, v7

    const-string v7, "rank"

    invoke-static {v3, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v23, v7

    const-string v7, "item_position"

    invoke-static {v3, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v24, v7

    const-string v7, "position_x"

    invoke-static {v3, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v25, v7

    const-string v7, "position_y"

    invoke-static {v3, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v26, v7

    const-string v7, "container_type"

    invoke-static {v3, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v27, v7

    const-string v7, "container_id"

    invoke-static {v3, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v28, v7

    const-string v7, "alpha"

    invoke-static {v3, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v29, v7

    const-string v7, "scale"

    invoke-static {v3, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v30, v7

    const-string v7, "angle"

    invoke-static {v3, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v31, v7

    const-string v7, "reference_package_name"

    invoke-static {v3, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v32, v7

    const-string v7, "extend_style"

    invoke-static {v3, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v33, v7

    new-instance v7, Ljava/util/ArrayList;

    move/from16 v34, v6

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-direct {v7, v6}, Ljava/util/ArrayList;-><init>(I)V

    :goto_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v36

    invoke-interface {v3, v12}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_1

    move/from16 v63, v4

    const/4 v6, 0x0

    goto :goto_2

    :cond_1
    invoke-interface {v3, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    move/from16 v63, v4

    :goto_2
    iget-object v4, v10, Lw8/d;->e:Ljava/lang/Object;

    check-cast v4, Lw8/y;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6}, Lw8/y;->h(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v37

    invoke-interface {v3, v13}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v38, 0x0

    goto :goto_3

    :cond_2
    invoke-interface {v3, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v38, v4

    :goto_3
    invoke-interface {v3, v15}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_3

    const/16 v39, 0x0

    goto :goto_4

    :cond_3
    invoke-interface {v3, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v39, v4

    :goto_4
    invoke-interface {v3, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_4

    const/16 v40, 0x0

    goto :goto_5

    :cond_4
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v40, v4

    :goto_5
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v41

    invoke-interface {v3, v9}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_5

    const/4 v4, 0x0

    goto :goto_6

    :cond_5
    invoke-interface {v3, v9}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v4

    :goto_6
    iget-object v6, v10, Lw8/d;->f:Ljava/lang/Object;

    check-cast v6, Loc/a;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4}, Loc/a;->A([B)Landroid/graphics/Bitmap;

    move-result-object v42

    invoke-interface {v3, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v43, 0x0

    goto :goto_7

    :cond_6
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v43, v4

    :goto_7
    invoke-interface {v3, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_7

    const/16 v44, 0x0

    goto :goto_8

    :cond_7
    invoke-interface {v3, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v44, v4

    :goto_8
    invoke-interface {v3, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v45

    invoke-interface {v3, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v46

    move/from16 v4, p3

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v47

    move/from16 v6, p5

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v48

    move/from16 p3, v0

    move/from16 v0, v20

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    move/from16 p5, v0

    iget-object v0, v10, Lw8/d;->e:Ljava/lang/Object;

    check-cast v0, Lw8/y;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v20 .. v20}, Lw8/y;->g(I)Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v49

    invoke-interface {v3, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v50

    move/from16 v0, v34

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v51

    move/from16 v34, v0

    move/from16 v0, v23

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v52

    move/from16 v23, v0

    move/from16 v0, v24

    invoke-interface {v3, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v20

    if-eqz v20, :cond_8

    move/from16 v24, v0

    const/16 v20, 0x0

    goto :goto_9

    :cond_8
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v20

    move/from16 v24, v0

    :goto_9
    iget-object v0, v10, Lw8/d;->e:Ljava/lang/Object;

    check-cast v0, Lw8/y;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v20 .. v20}, Lw8/y;->d(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v53

    move/from16 v0, v25

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v54

    move/from16 v25, v0

    move/from16 v0, v26

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v55

    move/from16 v26, v0

    move/from16 v0, v27

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    move/from16 v27, v0

    iget-object v0, v10, Lw8/d;->e:Ljava/lang/Object;

    check-cast v0, Lw8/y;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v20 .. v20}, Lw8/y;->e(I)Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v56

    move/from16 v0, v28

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v57

    move/from16 v28, v0

    move/from16 v0, v29

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v58

    move/from16 v29, v0

    move/from16 v0, v30

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v59

    move/from16 v30, v0

    move/from16 v0, v31

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v60

    move/from16 v31, v0

    move/from16 v0, v32

    invoke-interface {v3, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v20

    if-eqz v20, :cond_9

    move/from16 v32, v0

    move/from16 v0, v33

    const/16 v61, 0x0

    goto :goto_a

    :cond_9
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v20

    move/from16 v32, v0

    move-object/from16 v61, v20

    move/from16 v0, v33

    :goto_a
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v62

    move/from16 v33, v0

    new-instance v0, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v35, v0

    invoke-direct/range {v35 .. v62}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;I)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move/from16 v0, p3

    move/from16 v20, p5

    move/from16 p3, v4

    move/from16 p5, v6

    move/from16 v4, v63

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    goto/16 :goto_c

    :cond_a
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {p1 .. p1}, Lf3/l0;->Z()V

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lj8/c0;->d(Ljava/lang/String;)Lmm/f;

    move-result-object v2

    move-object/from16 v4, v18

    move-object/from16 v3, v19

    invoke-interface {v4, v3}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v5, "internalwidget"

    const/4 v6, 0x0

    invoke-interface {v4, v6, v5}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v8, v17

    invoke-interface {v4, v6, v8, v7}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    iget-object v7, v2, Lmm/f;->e:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    move-object/from16 v9, v16

    invoke-interface {v4, v6, v9, v7}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    iget-object v2, v2, Lmm/f;->h:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    move-object/from16 v7, p4

    invoke-interface {v4, v6, v7, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanX()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v10, v21

    invoke-interface {v4, v6, v10, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanY()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v11, v22

    invoke-interface {v4, v6, v11, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getAppWidgetId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, p2

    invoke-interface {v4, v6, v2, v1}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v4, v6, v5}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_b

    :cond_b
    move-object/from16 v4, v18

    move-object/from16 v3, v19

    invoke-interface {v4, v3}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move-object/from16 v0, p6

    const/4 v3, 0x0

    goto :goto_d

    :catchall_1
    move-exception v0

    move-object/from16 p1, v14

    :goto_c
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {p1 .. p1}, Lf3/l0;->Z()V

    throw v0

    :cond_c
    move-object/from16 p6, v0

    move-object v2, v4

    move-object v7, v8

    move-object v4, v1

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lj8/c0;->d(Ljava/lang/String;)Lmm/f;

    move-result-object v0

    iget-object v1, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    const/4 v3, 0x0

    invoke-interface {v4, v3, v9, v1}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-interface {v4, v3, v7, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getAppWidgetId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v3, v2, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    move-object/from16 v0, p6

    :goto_d
    invoke-interface {v4, v3, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method
