.class public final Lvf/d;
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

    const-string v0, "com.sec.android.app.launcher.easy.prefs"

    const-string v1, "Easy"

    invoke-direct {p0, p1, v0, p2, v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;-><init>(Landroid/content/Context;Ljava/lang/String;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;)V

    const-string p1, "EasyPreferenceDataSourceImpl"

    iput-object p1, p0, Lvf/d;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lvf/d;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final migrate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p1

    instance-of v1, v0, Lvf/c;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lvf/c;

    iget v2, v1, Lvf/c;->n:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lvf/c;->n:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lvf/c;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lvf/c;-><init>(Lvf/d;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v1, Lvf/c;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v1, Lvf/c;->n:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_2

    if-ne v4, v5, :cond_1

    iget-object v2, v1, Lvf/c;->k:Ljava/lang/String;

    iget-object v4, v1, Lvf/c;->j:Ljava/util/Iterator;

    iget-object v7, v1, Lvf/c;->i:Landroid/content/SharedPreferences$Editor;

    iget-object v8, v1, Lvf/c;->h:Landroid/content/SharedPreferences;

    iget-object v9, v1, Lvf/c;->e:Lvf/d;

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v0, v8

    goto/16 :goto_4

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v4, "com.sec.android.app.launcher.prefs"

    invoke-virtual {v0, v4, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const/4 v7, 0x2

    new-array v7, v7, [Lmm/f;

    new-instance v8, Lmm/f;

    const-string v9, "com.sec.android.app.launcher.homeeasy.defaultpage.prefs"

    const-string v10, "pref_default_home_page"

    invoke-direct {v8, v9, v10}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v8, v7, v6

    new-instance v8, Lmm/f;

    const-string v9, "com.sec.android.app.launcher.front_homeeasy.defaultpage.prefs"

    const-string v10, "pref_default_cover_home_page"

    invoke-direct {v8, v9, v10}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v8, v7, v5

    invoke-static {v7}, Lnm/u;->u0([Lmm/f;)Ljava/util/Map;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-object/from16 v19, v7

    move-object v7, v4

    move-object/from16 v4, v19

    :cond_3
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    move-object v15, v9

    check-cast v15, Ljava/lang/String;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    move-object v14, v8

    check-cast v14, Ljava/lang/String;

    const/4 v8, -0x1

    invoke-interface {v0, v15, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v10

    if-eq v10, v8, :cond_4

    move v8, v5

    goto :goto_2

    :cond_4
    move v8, v6

    :goto_2
    if-eqz v8, :cond_5

    goto :goto_3

    :cond_5
    const/4 v9, 0x0

    :goto_3
    if-eqz v9, :cond_3

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v13

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v11, "migrate : "

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " to "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    const/16 v16, 0x8

    const/16 v17, 0x0

    move-object v8, v2

    move/from16 v18, v13

    move/from16 v13, v16

    move-object/from16 v16, v14

    move-object/from16 v14, v17

    invoke-static/range {v8 .. v14}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v13, 0x4

    const/4 v14, 0x0

    iput-object v2, v1, Lvf/c;->e:Lvf/d;

    iput-object v0, v1, Lvf/c;->h:Landroid/content/SharedPreferences;

    iput-object v7, v1, Lvf/c;->i:Landroid/content/SharedPreferences$Editor;

    iput-object v4, v1, Lvf/c;->j:Ljava/util/Iterator;

    iput-object v15, v1, Lvf/c;->k:Ljava/lang/String;

    iput v5, v1, Lvf/c;->n:I

    move-object/from16 v9, v16

    move-object v12, v1

    invoke-static/range {v8 .. v14}, Lcom/honeyspace/sdk/source/PreferenceDataSource$DefaultImpls;->save$default(Lcom/honeyspace/sdk/source/PreferenceDataSource;Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v3, :cond_6

    return-object v3

    :cond_6
    move-object v9, v2

    move-object v2, v15

    :goto_4
    invoke-interface {v7, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-object v2, v9

    goto/16 :goto_1

    :cond_7
    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
