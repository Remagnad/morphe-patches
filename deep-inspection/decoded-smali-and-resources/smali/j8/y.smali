.class public final Lj8/y;
.super Lj8/e0;
.source "SourceFile"


# instance fields
.field public A:I

.field public B:I

.field public C:I

.field public D:I

.field public final E:Ljava/util/List;

.field public final p:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public final q:Ljava/util/HashMap;

.field public final r:Ljava/lang/String;

.field public s:Lcom/honeyspace/data/db/SpaceDB;

.field public t:I

.field public u:I

.field public final v:Ljava/util/ArrayList;

.field public w:Z

.field public x:I

.field public y:I

.field public z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/HashMap;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lj8/e0;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lj8/y;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object p3, p0, Lj8/y;->q:Ljava/util/HashMap;

    const-string p2, "HotseatItemRestoreParser"

    iput-object p2, p0, Lj8/y;->r:Ljava/lang/String;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lj8/y;->v:Ljava/util/ArrayList;

    const/4 p2, -0x1

    iput p2, p0, Lj8/y;->x:I

    iput p2, p0, Lj8/y;->y:I

    const-string p3, ""

    iput-object p3, p0, Lj8/y;->z:Ljava/lang/String;

    iput p2, p0, Lj8/y;->A:I

    iput p2, p0, Lj8/y;->B:I

    iput p2, p0, Lj8/y;->C:I

    iput p2, p0, Lj8/y;->D:I

    sget-object p2, Ldagger/hilt/android/EntryPointAccessors;->INSTANCE:Ldagger/hilt/android/EntryPointAccessors;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "context.applicationContext"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-class p2, Lj8/v;

    invoke-static {p1, p2}, Ldagger/hilt/android/EntryPointAccessors;->fromApplication(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj8/v;

    check-cast p1, Lgl/t;

    invoke-virtual {p1}, Lgl/t;->l0()Lq7/i0;

    move-result-object p1

    const-string p2, "OneUI"

    invoke-virtual {p1, p2}, Lq7/i0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_6

    check-cast p2, Ljavax/inject/Provider;

    invoke-interface {p2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const-string p3, "HomeOnly"

    invoke-virtual {p1, p3}, Lq7/i0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljavax/inject/Provider;

    if-eqz p3, :cond_0

    invoke-interface {p3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-nez p3, :cond_1

    :cond_0
    move-object p3, p2

    :cond_1
    const-string v0, "Easy"

    invoke-virtual {p1, v0}, Lq7/i0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/inject/Provider;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-nez v0, :cond_3

    :cond_2
    move-object v0, p2

    :cond_3
    const-string v1, "Dex"

    invoke-virtual {p1, v1}, Lq7/i0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljavax/inject/Provider;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-nez p1, :cond_5

    :cond_4
    move-object p1, p2

    :cond_5
    const/4 v1, 0x4

    new-array v1, v1, [Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 p2, 0x1

    aput-object p3, v1, p2

    const/4 p2, 0x2

    aput-object v0, v1, p2

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {v1}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lj8/y;->E:Ljava/util/List;

    return-void

    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Required value was null."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final A(Lcom/honeyspace/sdk/database/entity/ItemData;Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
    .locals 13

    new-instance v11, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    iget v0, p0, Lj8/y;->x:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lj8/y;->x:I

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v2

    iget-object v3, p0, Lj8/y;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v12, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget v5, p0, Lj8/y;->t:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v0, "screen"

    invoke-static {p0, p2, v0}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v8

    const/16 v9, 0x60

    const/4 v10, 0x0

    move-object v0, v11

    move-object v4, v12

    invoke-direct/range {v0 .. v10}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object p2

    sget-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne p2, v0, :cond_1

    iget p2, p0, Lj8/y;->D:I

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    invoke-virtual {p1, v12}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p0, p0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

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

.method public final B(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    const-string v4, "Error occurred during parse settings : "

    if-nez v3, :cond_0

    iget-object v5, v1, Lj8/y;->q:Ljava/util/HashMap;

    invoke-virtual {v5, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    return-void

    :cond_0
    invoke-virtual {v1, v2}, Lj8/e0;->g(Lj8/h0;)Lcom/honeyspace/data/db/SpaceDB;

    move-result-object v5

    iput-object v5, v1, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

    const/4 v6, 0x0

    const-string v7, "spaceDB"

    if-eqz v5, :cond_1e

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v8

    const-string v9, "type"

    invoke-static {v8, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "displayType"

    iget-object v10, v1, Lj8/y;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-static {v10, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v5

    invoke-virtual {v5, v8, v10}, Lw8/d;->f(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v5

    iput v5, v1, Lj8/y;->t:I

    sget-object v5, Lj8/h0;->h:Lj8/h0;

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-ne v2, v5, :cond_5

    sget-object v5, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v10, v5, :cond_5

    iput-boolean v9, v1, Lj8/y;->w:Z

    iget-object v5, v1, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v5

    invoke-virtual {v5}, Lw8/d;->d()Ljava/util/ArrayList;

    move-result-object v5

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v13

    sget-object v14, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v13, v14, :cond_2

    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v12

    sget-object v13, Lcom/honeyspace/sdk/database/field/ItemType;->STACKED_WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v12, v13, :cond_2

    move v12, v9

    goto :goto_1

    :cond_2
    move v12, v8

    :goto_1
    if-eqz v12, :cond_1

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v11, v1, Lj8/y;->v:Ljava/util/ArrayList;

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_5
    iput-boolean v8, v1, Lj8/y;->w:Z

    :cond_6
    iget-object v5, v1, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v5, :cond_1d

    invoke-static {v5}, Lj8/e0;->e(Lcom/honeyspace/data/db/SpaceDB;)I

    move-result v5

    iput v5, v1, Lj8/y;->u:I

    iget-boolean v5, v1, Lj8/y;->w:Z

    const/4 v10, 0x2

    if-eqz v5, :cond_c

    iget-object v5, v1, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v5, :cond_b

    invoke-static {v5}, Lj8/e0;->f(Lcom/honeyspace/data/db/SpaceDB;)I

    move-result v5

    iput v5, v1, Lj8/y;->x:I

    iget-object v5, v1, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v5, :cond_a

    invoke-virtual {v5}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v5

    invoke-virtual {v5}, Lw8/d;->c()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v5

    :cond_7
    invoke-interface {v5}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v5}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v11

    if-ne v11, v10, :cond_8

    move v11, v9

    goto :goto_3

    :cond_8
    move v11, v8

    :goto_3
    if-eqz v11, :cond_7

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v5

    iput v5, v1, Lj8/y;->D:I

    goto :goto_4

    :cond_9
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "List contains no element matching the predicate."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_b
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_c
    :goto_4
    iget-object v11, v1, Lj8/e0;->i:Lkotlinx/coroutines/CoroutineScope;

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Lj8/w;

    invoke-direct {v14, v1, v2, v6}, Lj8/w;-><init>(Lj8/y;Lj8/h0;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :try_start_0
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v5

    :cond_d
    :goto_5
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_e

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v7

    if-le v7, v5, :cond_1c

    :cond_e
    if-eq v6, v9, :cond_1c

    if-eq v6, v10, :cond_f

    goto :goto_5

    :cond_f
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "tag "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v3, :cond_10

    const-string v7, "tagName"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6}, Ldn/n;->x0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_10
    iget-boolean v7, v1, Lj8/y;->w:Z
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v11, "favorite"

    const-string v12, "pairApps"

    const-string v13, "shortcut"

    const-string v14, "deepshortcut"

    const-string v15, "multiPairApps"

    if-eqz v7, :cond_15

    if-eqz v6, :cond_1b

    :try_start_1
    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_0

    goto/16 :goto_7

    :sswitch_0
    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_11

    goto/16 :goto_7

    :cond_11
    invoke-virtual/range {p0 .. p1}, Lj8/y;->D(Lorg/xmlpull/v1/XmlPullParser;)V

    goto/16 :goto_7

    :sswitch_1
    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14

    goto/16 :goto_7

    :sswitch_2
    invoke-virtual {v6, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_12

    goto/16 :goto_7

    :cond_12
    invoke-virtual {v1, v0, v8}, Lj8/y;->I(Lorg/xmlpull/v1/XmlPullParser;Z)V

    goto/16 :goto_7

    :sswitch_3
    invoke-virtual {v6, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_13

    goto :goto_7

    :cond_13
    invoke-virtual {v1, v0, v9}, Lj8/y;->I(Lorg/xmlpull/v1/XmlPullParser;Z)V

    goto :goto_7

    :sswitch_4
    invoke-virtual {v6, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14

    goto :goto_7

    :cond_14
    invoke-virtual/range {p0 .. p1}, Lj8/y;->J(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_7

    :cond_15
    if-eqz v6, :cond_1a

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_1

    goto :goto_6

    :sswitch_5
    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_16

    goto :goto_6

    :cond_16
    invoke-virtual/range {p0 .. p1}, Lj8/y;->C(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_6

    :sswitch_6
    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_19

    goto :goto_6

    :sswitch_7
    invoke-virtual {v6, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_17

    goto :goto_6

    :cond_17
    invoke-virtual {v1, v0, v8}, Lj8/y;->H(Lorg/xmlpull/v1/XmlPullParser;Z)V

    goto :goto_6

    :sswitch_8
    invoke-virtual {v6, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_18

    goto :goto_6

    :cond_18
    invoke-virtual {v1, v0, v9}, Lj8/y;->H(Lorg/xmlpull/v1/XmlPullParser;Z)V

    goto :goto_6

    :sswitch_9
    invoke-virtual {v6, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_19

    goto :goto_6

    :cond_19
    invoke-virtual/range {p0 .. p1}, Lj8/y;->G(Lorg/xmlpull/v1/XmlPullParser;)V

    :cond_1a
    :goto_6
    const-string v7, "appsbutton"

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1b

    invoke-virtual {v1, v2}, Lj8/y;->E(Lj8/h0;)V

    :cond_1b
    :goto_7
    const-string v7, "folder"

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-virtual {v1, v0, v3}, Lj8/y;->F(Lorg/xmlpull/v1/XmlPullParser;Z)V
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_5

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_8

    :catch_1
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1c
    :goto_8
    return-void

    :cond_1d
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_1e
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    nop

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

.method public final C(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 3

    iget v0, p0, Lj8/y;->u:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lj8/y;->u:I

    iget v1, p0, Lj8/y;->t:I

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, p1, v2}, Lj8/e0;->j(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    const-string v1, "screen"

    invoke-static {p0, p1, v1}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p1, p0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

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

.method public final D(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2

    invoke-virtual {p0, p1}, Lj8/y;->x(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lj8/y;->u(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    :cond_0
    invoke-virtual {p0, v0, p1}, Lj8/y;->A(Lcom/honeyspace/sdk/database/entity/ItemData;Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p1

    iget-object v0, p0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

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

.method public final E(Lj8/h0;)V
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[parseAppsButton] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lj8/e0;->i:Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lj8/x;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lj8/x;-><init>(Lj8/y;Lj8/h0;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final F(Lorg/xmlpull/v1/XmlPullParser;Z)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-boolean v2, v0, Lj8/y;->w:Z

    const-string v3, "screen"

    const-string v4, "spaceDB"

    const/4 v6, 0x1

    if-eqz v2, :cond_0

    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lj8/y;->y:I

    const-string v2, "title"

    invoke-static {v0, v1, v2}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lj8/y;->z:Ljava/lang/String;

    const-string v2, "color"

    invoke-static {v0, v1, v2}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lj8/y;->A:I

    const-string v2, "options"

    invoke-static {v0, v1, v2}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lj8/y;->B:I

    const/4 v2, -0x1

    goto :goto_0

    :cond_0
    iget v2, v0, Lj8/y;->u:I

    add-int/2addr v2, v6

    iput v2, v0, Lj8/y;->u:I

    iget v7, v0, Lj8/y;->t:I

    invoke-virtual {v0, v1, v2, v7}, Lj8/e0;->l(Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v7

    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object v8, v0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v8, :cond_16

    invoke-virtual {v8}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v8

    invoke-virtual {v8, v7}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "[parseFolder] "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v7

    :goto_1
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v8

    const/4 v9, 0x3

    if-ne v8, v9, :cond_1

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v9

    if-le v9, v7, :cond_15

    :cond_1
    if-eq v8, v6, :cond_15

    const/4 v9, 0x2

    if-eq v8, v9, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "tag "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v9, "tagName"

    if-eqz p2, :cond_3

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8}, Ldn/n;->x0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :cond_3
    iget-boolean v10, v0, Lj8/y;->w:Z

    const/4 v11, 0x0

    const-string v12, "favorite"

    const-string v13, "pairApps"

    const-string v14, "shortcut"

    const-string v15, "deepshortcut"

    const-string v5, "multiPairApps"

    if-eqz v10, :cond_e

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    goto/16 :goto_2

    :cond_4
    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v5

    invoke-virtual/range {p0 .. p1}, Lj8/y;->x(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v8

    if-nez v8, :cond_5

    invoke-virtual {v0, v1, v5}, Lj8/y;->u(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v8

    :cond_5
    invoke-virtual {v0, v8, v5}, Lj8/y;->z(Lcom/honeyspace/sdk/database/entity/ItemData;I)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v5

    goto :goto_3

    :sswitch_1
    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    goto :goto_2

    :sswitch_2
    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    goto :goto_2

    :cond_6
    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v5

    invoke-virtual/range {p0 .. p1}, Lj8/y;->y(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v8

    if-nez v8, :cond_7

    invoke-virtual {v0, v1, v11, v5}, Lj8/y;->w(Lorg/xmlpull/v1/XmlPullParser;ZI)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v8

    :cond_7
    invoke-virtual {v0, v8, v5}, Lj8/y;->z(Lcom/honeyspace/sdk/database/entity/ItemData;I)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v5

    goto :goto_3

    :sswitch_3
    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    goto :goto_2

    :cond_8
    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v5

    invoke-virtual/range {p0 .. p1}, Lj8/y;->y(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v8

    if-nez v8, :cond_9

    invoke-virtual {v0, v1, v6, v5}, Lj8/y;->w(Lorg/xmlpull/v1/XmlPullParser;ZI)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v8

    :cond_9
    invoke-virtual {v0, v8, v5}, Lj8/y;->z(Lcom/honeyspace/sdk/database/entity/ItemData;I)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v5

    goto :goto_3

    :sswitch_4
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    goto :goto_2

    :cond_a
    invoke-static {v0, v1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v5

    invoke-virtual/range {p0 .. p1}, Lj8/y;->y(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v8

    if-nez v8, :cond_b

    invoke-virtual {v0, v1, v5}, Lj8/y;->v(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v8

    :cond_b
    invoke-virtual {v0, v8, v5}, Lj8/y;->z(Lcom/honeyspace/sdk/database/entity/ItemData;I)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v5

    goto :goto_3

    :goto_2
    const/4 v5, 0x0

    :goto_3
    if-nez v5, :cond_c

    goto/16 :goto_1

    :cond_c
    iget-object v8, v0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v8, :cond_d

    invoke-virtual {v8}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v8

    invoke-virtual {v8, v5}, Lw8/d;->n(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "[parseFolderChildForHomeOnlyFront] "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_d
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_e
    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_1

    goto :goto_4

    :sswitch_5
    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    goto :goto_4

    :cond_f
    iget v5, v0, Lj8/y;->u:I

    add-int/2addr v5, v6

    iput v5, v0, Lj8/y;->u:I

    invoke-virtual {v0, v5, v2, v1, v11}, Lj8/e0;->i(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v5

    goto :goto_5

    :sswitch_6
    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    goto :goto_4

    :sswitch_7
    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10

    goto :goto_4

    :cond_10
    iget v5, v0, Lj8/y;->u:I

    add-int/2addr v5, v6

    iput v5, v0, Lj8/y;->u:I

    invoke-virtual {v0, v5, v2, v1, v11}, Lj8/e0;->o(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v5

    goto :goto_5

    :sswitch_8
    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11

    goto :goto_4

    :cond_11
    iget v5, v0, Lj8/y;->u:I

    add-int/2addr v5, v6

    iput v5, v0, Lj8/y;->u:I

    invoke-virtual {v0, v5, v2, v1, v6}, Lj8/e0;->o(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v5

    goto :goto_5

    :sswitch_9
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    goto :goto_4

    :cond_12
    iget v5, v0, Lj8/y;->u:I

    add-int/2addr v5, v6

    iput v5, v0, Lj8/y;->u:I

    invoke-virtual {v0, v1, v5, v2}, Lj8/e0;->m(Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v5

    goto :goto_5

    :goto_4
    const/4 v5, 0x0

    :goto_5
    if-nez v5, :cond_13

    goto/16 :goto_1

    :cond_13
    iget-object v8, v0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v8, :cond_14

    invoke-virtual {v8}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v8

    invoke-virtual {v8, v5}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "[parseFolderChild] "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_14
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_15
    return-void

    :cond_16
    const/4 v0, 0x0

    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    nop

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

.method public final G(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2

    iget v0, p0, Lj8/y;->u:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lj8/y;->u:I

    iget v1, p0, Lj8/y;->t:I

    invoke-virtual {p0, p1, v0, v1}, Lj8/e0;->n(Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    const-string v1, "screen"

    invoke-static {p0, p1, v1}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p1, p0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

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

.method public final H(Lorg/xmlpull/v1/XmlPullParser;Z)V
    .locals 2

    iget v0, p0, Lj8/y;->u:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lj8/y;->u:I

    iget v1, p0, Lj8/y;->t:I

    invoke-virtual {p0, v0, v1, p1, p2}, Lj8/e0;->p(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p2

    const-string v0, "screen"

    invoke-static {p0, p1, v0}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p1, p0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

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

.method public final I(Lorg/xmlpull/v1/XmlPullParser;Z)V
    .locals 1

    invoke-virtual {p0, p1}, Lj8/y;->y(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    invoke-virtual {p0, p1, p2, v0}, Lj8/y;->w(Lorg/xmlpull/v1/XmlPullParser;ZI)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    :cond_0
    invoke-virtual {p0, v0, p1}, Lj8/y;->A(Lcom/honeyspace/sdk/database/entity/ItemData;Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p1

    iget-object p2, p0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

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

.method public final J(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2

    invoke-virtual {p0, p1}, Lj8/y;->y(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lj8/y;->v(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    :cond_0
    invoke-virtual {p0, v0, p1}, Lj8/y;->A(Lcom/honeyspace/sdk/database/entity/ItemData;Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p1

    iget-object v0, p0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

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

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lj8/y;->r:Ljava/lang/String;

    return-object p0
.end method

.method public final u(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 3

    iget v0, p0, Lj8/y;->u:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lj8/y;->u:I

    iget v2, p0, Lj8/y;->D:I

    invoke-virtual {p0, v0, v2, p1, v1}, Lj8/e0;->j(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p2, p0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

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

.method public final v(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 2

    iget v0, p0, Lj8/y;->u:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lj8/y;->u:I

    iget v1, p0, Lj8/y;->D:I

    invoke-virtual {p0, p1, v0, v1}, Lj8/e0;->n(Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p2, p0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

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

.method public final w(Lorg/xmlpull/v1/XmlPullParser;ZI)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 2

    iget v0, p0, Lj8/y;->u:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lj8/y;->u:I

    iget v1, p0, Lj8/y;->D:I

    invoke-virtual {p0, v0, v1, p1, p2}, Lj8/e0;->p(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p2, p0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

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

.method public final x(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 3

    const-string v0, "packageName"

    invoke-static {p0, p1, v0}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "className"

    invoke-static {p0, p1, v1}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lj8/e0;->s(Ljava/lang/String;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object p1

    iget-object p0, p0, Lj8/y;->v:Ljava/util/ArrayList;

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

.method public final y(Lorg/xmlpull/v1/XmlPullParser;)Lcom/honeyspace/sdk/database/entity/ItemData;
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
    iget-object p0, p0, Lj8/y;->v:Ljava/util/ArrayList;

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

.method public final z(Lcom/honeyspace/sdk/database/entity/ItemData;I)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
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

    iput v6, v0, Lj8/y;->C:I

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v6

    if-eq v6, v5, :cond_3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-eq v6, v7, :cond_0

    goto :goto_0

    :cond_0
    iget-object v6, v0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v6

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v7

    invoke-virtual {v6, v7}, Lw8/d;->h(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v0, Lj8/y;->z:Ljava/lang/String;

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

    iget v6, v0, Lj8/y;->u:I

    add-int/2addr v6, v4

    move v8, v6

    iput v6, v0, Lj8/y;->u:I

    sget-object v9, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    iget-object v10, v0, Lj8/y;->z:Ljava/lang/String;

    iget v6, v0, Lj8/y;->D:I

    move/from16 v29, v6

    iget v6, v0, Lj8/y;->A:I

    move/from16 v18, v6

    iget v6, v0, Lj8/y;->B:I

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

    iget-object v7, v0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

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

    iget v6, v0, Lj8/y;->u:I

    iput v6, v0, Lj8/y;->C:I

    goto :goto_2

    :cond_4
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    :goto_2
    new-instance v6, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    iget v7, v0, Lj8/y;->x:I

    add-int/lit8 v8, v7, 0x1

    iput v8, v0, Lj8/y;->x:I

    iget v9, v0, Lj8/y;->C:I

    iget-object v10, v0, Lj8/y;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v11, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget v12, v0, Lj8/y;->t:I

    const/4 v13, 0x0

    const/4 v14, 0x0

    iget v15, v0, Lj8/y;->y:I

    const/16 v16, 0x60

    const/16 v17, 0x0

    move-object v7, v6

    invoke-direct/range {v7 .. v17}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    iget-object v7, v0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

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
    iget v6, v0, Lj8/y;->C:I

    invoke-virtual {v1, v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    sget-object v10, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v1, v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual/range {p1 .. p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    invoke-virtual {v1, v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionX(I)V

    invoke-virtual {v1, v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionY(I)V

    iget-object v5, v0, Lj8/y;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v5, :cond_8

    invoke-virtual {v5}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v2

    invoke-virtual {v2, v1}, Lw8/d;->o(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v2, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    iget v3, v0, Lj8/y;->x:I

    add-int/lit8 v7, v3, 0x1

    iput v7, v0, Lj8/y;->x:I

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v8

    iget-object v9, v0, Lj8/y;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget v11, v0, Lj8/y;->C:I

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
