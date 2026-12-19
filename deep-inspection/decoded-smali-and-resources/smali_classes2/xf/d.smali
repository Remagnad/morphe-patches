.class public final Lxf/d;
.super Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "com.sec.android.app.launcher.prefs"

    const-string v1, "OneUI"

    invoke-direct {p0, p1, v0, p2, v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;-><init>(Landroid/content/Context;Ljava/lang/String;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;)V

    const-string p1, "OneUiPreferenceDataSourceImpl"

    iput-object p1, p0, Lxf/d;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lxf/d;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final migrate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 24

    move-object/from16 v0, p1

    instance-of v1, v0, Lxf/c;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lxf/c;

    iget v2, v1, Lxf/c;->n:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lxf/c;->n:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lxf/c;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lxf/c;-><init>(Lxf/d;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v1, Lxf/c;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v1, Lxf/c;->n:I

    const/4 v5, 0x1

    const/4 v7, 0x2

    const/4 v8, 0x3

    const/4 v9, 0x0

    const-string v10, " to "

    const-string v11, "migrate : "

    const-string v12, "com.sec.android.app.launcher.prefs"

    if-eqz v4, :cond_4

    if-eq v4, v5, :cond_3

    if-eq v4, v7, :cond_2

    if-ne v4, v8, :cond_1

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v2, v1, Lxf/c;->k:Ljava/lang/String;

    iget-object v4, v1, Lxf/c;->j:Ljava/util/Iterator;

    iget-object v5, v1, Lxf/c;->i:Landroid/content/SharedPreferences$Editor;

    iget-object v9, v1, Lxf/c;->h:Landroid/content/SharedPreferences;

    iget-object v13, v1, Lxf/c;->e:Lxf/d;

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_3
    iget-object v2, v1, Lxf/c;->k:Ljava/lang/String;

    iget-object v4, v1, Lxf/c;->j:Ljava/util/Iterator;

    iget-object v13, v1, Lxf/c;->i:Landroid/content/SharedPreferences$Editor;

    iget-object v14, v1, Lxf/c;->h:Landroid/content/SharedPreferences;

    iget-object v15, v1, Lxf/c;->e:Lxf/d;

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_4
    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v12, v9}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const/16 v13, 0xc

    new-array v13, v13, [Lmm/f;

    new-instance v14, Lmm/f;

    const-string v15, "Workspace.CellX"

    invoke-direct {v14, v15, v15}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v14, v13, v9

    new-instance v14, Lmm/f;

    const-string v15, "Workspace.CellY"

    invoke-direct {v14, v15, v15}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v14, v13, v5

    new-instance v14, Lmm/f;

    const-string v15, "Apps.CellX"

    invoke-direct {v14, v15, v15}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v14, v13, v7

    new-instance v14, Lmm/f;

    const-string v15, "Apps.CellY"

    invoke-direct {v14, v15, v15}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v14, v13, v8

    new-instance v14, Lmm/f;

    const-string v15, "Workspace.Hotseat.Count"

    invoke-direct {v14, v15, v15}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v15, 0x4

    aput-object v14, v13, v15

    new-instance v14, Lmm/f;

    const-string v15, "com.sec.android.app.launcher.home.defaultpage.prefs"

    const-string v6, "pref_default_home_page"

    invoke-direct {v14, v15, v6}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v6, 0x5

    aput-object v14, v13, v6

    new-instance v6, Lmm/f;

    const-string v14, "com.sec.android.app.launcher.homefront.defaultpage.prefs"

    const-string v15, "pref_default_cover_home_page"

    invoke-direct {v6, v14, v15}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v14, 0x6

    aput-object v6, v13, v14

    new-instance v6, Lmm/f;

    const-string v14, "Workspace.Cell.front2X"

    const-string v15, "front_Workspace.CellX"

    invoke-direct {v6, v14, v15}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v14, 0x7

    aput-object v6, v13, v14

    new-instance v6, Lmm/f;

    const-string v14, "Workspace.Cell.front2Y"

    const-string v15, "front_Workspace.CellY"

    invoke-direct {v6, v14, v15}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x8

    aput-object v6, v13, v14

    new-instance v6, Lmm/f;

    const-string v14, "Apps.Cell.front2X"

    const-string v15, "front_Apps.CellX"

    invoke-direct {v6, v14, v15}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x9

    aput-object v6, v13, v14

    new-instance v6, Lmm/f;

    const-string v14, "Apps.Cell.front2Y"

    const-string v15, "front_Apps.CellY"

    invoke-direct {v6, v14, v15}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0xa

    aput-object v6, v13, v14

    new-instance v6, Lmm/f;

    const-string v14, "Workspace.Hotseat.Count.front2"

    const-string v15, "front_Workspace.Hotseat.Count"

    invoke-direct {v6, v14, v15}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0xb

    aput-object v6, v13, v14

    invoke-static {v13}, Lnm/u;->u0([Lmm/f;)Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object/from16 v23, v6

    move-object v6, v0

    move-object v0, v4

    move-object/from16 v4, v23

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Map$Entry;

    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Ljava/lang/String;

    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Ljava/lang/String;

    const/4 v13, -0x1

    invoke-interface {v6, v15, v13}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v16

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v7

    if-eq v7, v13, :cond_5

    move v7, v5

    goto :goto_2

    :cond_5
    move v7, v9

    :goto_2
    if-eqz v7, :cond_6

    goto :goto_3

    :cond_6
    const/16 v16, 0x0

    :goto_3
    if-eqz v16, :cond_8

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getContext()Landroid/content/Context;

    move-result-object v16

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v17

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    const/16 v19, 0x0

    const/16 v20, 0x8

    const/16 v21, 0x0

    move-object v13, v2

    move-object/from16 v22, v14

    move-object/from16 v14, v16

    move-object v9, v15

    move-object/from16 v15, v17

    move-object/from16 v16, v18

    move-object/from16 v17, v19

    move/from16 v18, v20

    move-object/from16 v19, v21

    invoke-static/range {v13 .. v19}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v18, 0x4

    const/16 v19, 0x0

    iput-object v2, v1, Lxf/c;->e:Lxf/d;

    iput-object v6, v1, Lxf/c;->h:Landroid/content/SharedPreferences;

    iput-object v0, v1, Lxf/c;->i:Landroid/content/SharedPreferences$Editor;

    iput-object v4, v1, Lxf/c;->j:Ljava/util/Iterator;

    iput-object v9, v1, Lxf/c;->k:Ljava/lang/String;

    iput v5, v1, Lxf/c;->n:I

    move-object/from16 v14, v22

    move-object/from16 v17, v1

    invoke-static/range {v13 .. v19}, Lcom/honeyspace/sdk/source/PreferenceDataSource$DefaultImpls;->save$default(Lcom/honeyspace/sdk/source/PreferenceDataSource;Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v3, :cond_7

    return-object v3

    :cond_7
    move-object v13, v0

    move-object v15, v2

    move-object v14, v6

    move-object v2, v9

    :goto_4
    invoke-interface {v13, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-object v0, v13

    move-object v6, v14

    move-object v2, v15

    :cond_8
    const/4 v7, 0x2

    const/4 v9, 0x0

    goto/16 :goto_1

    :cond_9
    new-array v4, v8, [Lmm/f;

    new-instance v7, Lmm/f;

    const-string v9, "AppsStage.ViewType"

    invoke-direct {v7, v9, v9}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v9, 0x0

    aput-object v7, v4, v9

    new-instance v7, Lmm/f;

    const-string v9, "pref_folder_grid"

    const-string v13, "Folder.Grid"

    invoke-direct {v7, v9, v13}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v7, v4, v5

    new-instance v5, Lmm/f;

    const-string v7, "pref_folder_grid_front"

    const-string v9, "front_Folder.Grid"

    invoke-direct {v5, v7, v9}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v7, 0x2

    aput-object v5, v4, v7

    invoke-static {v4}, Lnm/u;->u0([Lmm/f;)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v5, v0

    move-object v9, v6

    :cond_a
    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v7, 0x0

    invoke-interface {v9, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_a

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x8

    const/16 v20, 0x0

    const/16 v19, 0x0

    move-object v13, v2

    move-object/from16 v21, v15

    move-object v15, v7

    invoke-static/range {v13 .. v19}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    const/16 v16, 0x0

    const/16 v18, 0x4

    iput-object v2, v1, Lxf/c;->e:Lxf/d;

    iput-object v9, v1, Lxf/c;->h:Landroid/content/SharedPreferences;

    iput-object v5, v1, Lxf/c;->i:Landroid/content/SharedPreferences$Editor;

    iput-object v4, v1, Lxf/c;->j:Ljava/util/Iterator;

    iput-object v6, v1, Lxf/c;->k:Ljava/lang/String;

    const/4 v7, 0x2

    iput v7, v1, Lxf/c;->n:I

    move-object v14, v0

    move-object/from16 v15, v21

    move-object/from16 v17, v1

    move-object/from16 v19, v20

    invoke-static/range {v13 .. v19}, Lcom/honeyspace/sdk/source/PreferenceDataSource$DefaultImpls;->save$default(Lcom/honeyspace/sdk/source/PreferenceDataSource;Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_b

    return-object v3

    :cond_b
    move-object v13, v2

    move-object v2, v6

    :goto_6
    invoke-interface {v5, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-object v2, v13

    goto :goto_5

    :cond_c
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v0, 0x0

    iput-object v0, v1, Lxf/c;->e:Lxf/d;

    iput-object v0, v1, Lxf/c;->h:Landroid/content/SharedPreferences;

    iput-object v0, v1, Lxf/c;->i:Landroid/content/SharedPreferences$Editor;

    iput-object v0, v1, Lxf/c;->j:Ljava/util/Iterator;

    iput-object v0, v1, Lxf/c;->k:Ljava/lang/String;

    iput v8, v1, Lxf/c;->n:I

    invoke-virtual {v2, v12, v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->migrateFolderGrid(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_d

    return-object v3

    :cond_d
    :goto_7
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
