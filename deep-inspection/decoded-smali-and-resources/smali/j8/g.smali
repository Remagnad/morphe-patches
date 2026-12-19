.class public final Lj8/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public final i:Ljava/util/HashMap;

.field public final j:Ljava/lang/String;

.field public final k:Lkotlinx/coroutines/CoroutineScope;

.field public final l:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public m:I

.field public n:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/HashMap;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj8/g;->e:Landroid/content/Context;

    iput-object p2, p0, Lj8/g;->h:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object p3, p0, Lj8/g;->i:Ljava/util/HashMap;

    const-string p2, "AppsLayoutRestoreParser"

    iput-object p2, p0, Lj8/g;->j:Ljava/lang/String;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p2

    iput-object p2, p0, Lj8/g;->k:Lkotlinx/coroutines/CoroutineScope;

    sget-object p2, Ldagger/hilt/android/EntryPointAccessors;->INSTANCE:Ldagger/hilt/android/EntryPointAccessors;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "context.applicationContext"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-class p2, Lj8/b;

    invoke-static {p1, p2}, Ldagger/hilt/android/EntryPointAccessors;->fromApplication(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj8/b;

    check-cast p1, Lgl/t;

    invoke-virtual {p1}, Lgl/t;->l0()Lq7/i0;

    move-result-object p1

    const-string p2, "OneUI"

    invoke-virtual {p1, p2}, Lq7/i0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    check-cast p1, Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    const-string p2, "requireNotNull(dataSourc\u2026I_HOME_SPACE_NAME]).get()"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p1, p0, Lj8/g;->l:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const/4 p1, -0x1

    iput p1, p0, Lj8/g;->m:I

    iput p1, p0, Lj8/g;->n:I

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Required value was null."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Z)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sget-object v1, Lj8/h0;->e:Lj8/h0;

    const/4 v2, -0x1

    iget-object v3, p0, Lj8/g;->i:Ljava/util/HashMap;

    const/4 v4, 0x4

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    const-string p3, "apps_grid_list"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p1

    if-eq p1, v4, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    const-string p2, "grids"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_2

    goto/16 :goto_2

    :cond_2
    sget-object p2, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    const-string p3, ","

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/honeyspace/common/utils/BnrUtils;->setAppsGrid(Ljava/util/List;)V

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/BnrUtils;->getAppsGrid()Ljava/util/List;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "restore AppsGridList : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_2

    :sswitch_1
    const-string v0, "Rows_appOrder"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_2

    :cond_3
    if-nez p3, :cond_4

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, p3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto/16 :goto_2

    :cond_4
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p1

    if-eq p1, v4, :cond_5

    goto/16 :goto_2

    :cond_5
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lj8/g;->m:I

    iget p2, p0, Lj8/g;->n:I

    if-eq p2, v2, :cond_c

    invoke-virtual {p0, p2, p1}, Lj8/g;->b(II)V

    iput v2, p0, Lj8/g;->n:I

    iput v2, p0, Lj8/g;->m:I

    goto :goto_2

    :sswitch_2
    const-string p3, "viewType_appOrder"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_2

    :cond_6
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p1

    if-eq p1, v4, :cond_7

    goto :goto_2

    :cond_7
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CUSTOM"

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    sget-object p1, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->CUSTOM_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    goto :goto_1

    :cond_8
    sget-object p1, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->ALPHABETIC_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    :goto_1
    iget-object v0, p0, Lj8/g;->k:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lj8/c;

    const/4 p2, 0x0

    invoke-direct {v3, p0, p1, p2}, Lj8/c;-><init>(Lj8/g;Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_2

    :sswitch_3
    const-string v0, "Columns_appOrder"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_2

    :cond_9
    if-nez p3, :cond_a

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, p3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    goto :goto_2

    :cond_a
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p1

    if-eq p1, v4, :cond_b

    goto :goto_2

    :cond_b
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lj8/g;->n:I

    iget p2, p0, Lj8/g;->m:I

    if-eq p2, v2, :cond_c

    invoke-virtual {p0, p1, p2}, Lj8/g;->b(II)V

    iput v2, p0, Lj8/g;->n:I

    iput v2, p0, Lj8/g;->m:I

    :cond_c
    :goto_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6d385011 -> :sswitch_3
        -0x261a6993 -> :sswitch_2
        -0x695d2cd -> :sswitch_1
        0x2260d86a -> :sswitch_0
    .end sparse-switch
.end method

.method public final b(II)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p2

    new-instance v2, Lkotlin/jvm/internal/x;

    invoke-direct {v2}, Lkotlin/jvm/internal/x;-><init>()V

    move/from16 v3, p1

    iput v3, v2, Lkotlin/jvm/internal/x;->e:I

    new-instance v3, Lkotlin/jvm/internal/x;

    invoke-direct {v3}, Lkotlin/jvm/internal/x;-><init>()V

    iput v1, v3, Lkotlin/jvm/internal/x;->e:I

    iget v4, v2, Lkotlin/jvm/internal/x;->e:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "restoreGrid : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "x"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v5, v0, Lj8/g;->e:Landroid/content/Context;

    iget-object v6, v0, Lj8/g;->h:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v6, v1, :cond_0

    sget-object v1, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/GridList;->getFoldableCoverGridList()Ljava/util/List;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-static {v5}, Lj8/l;->a(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    :goto_0
    sget-object v13, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    iget v9, v2, Lkotlin/jvm/internal/x;->e:I

    iget v10, v3, Lkotlin/jvm/internal/x;->e:I

    iget-object v11, v0, Lj8/g;->h:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v12, 0x0

    move-object v7, v13

    move-object v8, v1

    invoke-virtual/range {v7 .. v12}, Lcom/honeyspace/common/utils/BnrUtils;->isNeededToRestoreHomeUpGrid(Ljava/util/List;IILcom/honeyspace/sdk/database/field/DisplayType;Z)Z

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x1

    const-string v10, "["

    const/4 v11, 0x0

    if-eqz v7, :cond_4

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0xc

    goto :goto_1

    :cond_1
    const/4 v1, 0x7

    :goto_1
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x4

    if-gt v7, v1, :cond_3

    move v12, v7

    :goto_2
    if-gt v7, v1, :cond_2

    move v13, v7

    :goto_3
    new-instance v14, Landroid/graphics/Point;

    invoke-direct {v14, v12, v13}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v5, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eq v13, v1, :cond_2

    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    :cond_2
    if-eq v12, v1, :cond_3

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_3
    move-object v1, v5

    goto :goto_5

    :cond_4
    invoke-virtual {v13, v6}, Lcom/honeyspace/common/utils/BnrUtils;->needToSetDefaultGrid(Lcom/honeyspace/sdk/database/field/DisplayType;)Z

    move-result v7

    if-eqz v7, :cond_9

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v7

    const/4 v12, 0x6

    if-eqz v7, :cond_5

    iput v12, v2, Lkotlin/jvm/internal/x;->e:I

    iput v12, v3, Lkotlin/jvm/internal/x;->e:I

    goto :goto_4

    :cond_5
    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-static {v5}, Lj8/l;->c(Landroid/content/Context;)D

    move-result-wide v13

    const-wide/high16 v15, 0x402c000000000000L    # 14.0

    cmpl-double v1, v13, v15

    if-ltz v1, :cond_6

    move v8, v9

    :cond_6
    const/4 v1, 0x5

    if-eqz v8, :cond_7

    const/16 v5, 0x8

    iput v5, v2, Lkotlin/jvm/internal/x;->e:I

    iput v1, v3, Lkotlin/jvm/internal/x;->e:I

    goto :goto_4

    :cond_7
    iput v12, v2, Lkotlin/jvm/internal/x;->e:I

    iput v1, v3, Lkotlin/jvm/internal/x;->e:I

    :cond_8
    :goto_4
    invoke-virtual {v6}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    iget v5, v2, Lkotlin/jvm/internal/x;->e:I

    iget v6, v3, Lkotlin/jvm/internal/x;->e:I

    const-string v7, "] restore default AppsGrid : "

    invoke-static {v10, v1, v7, v5, v4}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v4, v0, Lj8/g;->k:Lkotlinx/coroutines/CoroutineScope;

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lj8/d;

    invoke-direct {v7, v0, v2, v3, v11}, Lj8/d;-><init>(Lj8/g;Lkotlin/jvm/internal/x;Lkotlin/jvm/internal/x;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_9
    :goto_5
    new-instance v5, Landroid/graphics/Point;

    iget v7, v2, Lkotlin/jvm/internal/x;->e:I

    iget v12, v3, Lkotlin/jvm/internal/x;->e:I

    invoke-direct {v5, v7, v12}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    iget v5, v2, Lkotlin/jvm/internal/x;->e:I

    iget v7, v3, Lkotlin/jvm/internal/x;->e:I

    const/4 v12, 0x2

    new-array v12, v12, [I

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v13, v8

    move v14, v13

    :catch_0
    :cond_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/graphics/Point;

    :try_start_0
    iget v13, v15, Landroid/graphics/Point;->x:I

    iget v14, v15, Landroid/graphics/Point;->y:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-gt v5, v13, :cond_a

    if-gt v7, v14, :cond_a

    :cond_b
    if-lez v13, :cond_c

    if-lez v14, :cond_c

    aput v13, v12, v8

    aput v14, v12, v9

    :cond_c
    aget v1, v12, v8

    iput v1, v2, Lkotlin/jvm/internal/x;->e:I

    aget v1, v12, v9

    iput v1, v3, Lkotlin/jvm/internal/x;->e:I

    iget v5, v2, Lkotlin/jvm/internal/x;->e:I

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "findNearestGridSize : "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_d
    invoke-virtual {v6}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    iget v5, v2, Lkotlin/jvm/internal/x;->e:I

    iget v7, v3, Lkotlin/jvm/internal/x;->e:I

    const-string v8, "] restore AppsGrid : "

    invoke-static {v10, v1, v8, v5, v4}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v6, v1, :cond_e

    iget-object v12, v0, Lj8/g;->k:Lkotlinx/coroutines/CoroutineScope;

    const/4 v13, 0x0

    const/4 v14, 0x0

    new-instance v15, Lj8/e;

    invoke-direct {v15, v0, v2, v3, v11}, Lj8/e;-><init>(Lj8/g;Lkotlin/jvm/internal/x;Lkotlin/jvm/internal/x;Lkotlin/coroutines/Continuation;)V

    const/16 v16, 0x3

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_6

    :cond_e
    iget-object v1, v0, Lj8/g;->k:Lkotlinx/coroutines/CoroutineScope;

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lj8/f;

    invoke-direct {v6, v0, v2, v3, v11}, Lj8/f;-><init>(Lj8/g;Lkotlin/jvm/internal/x;Lkotlin/jvm/internal/x;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    move-object v0, v1

    move-object v1, v4

    move-object v2, v5

    move-object v3, v6

    move v4, v7

    move-object v5, v8

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_6
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lj8/g;->j:Ljava/lang/String;

    return-object p0
.end method
