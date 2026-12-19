.class public final Ldf/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lff/e;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final h:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final i:Landroid/content/Context;

.field public final j:Lkotlinx/coroutines/CoroutineScope;

.field public final k:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final l:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final m:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public final n:Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

.field public final o:Ljava/lang/String;

.field public oneUiSpanSupporter:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final p:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;)V
    .locals 1
    .param p3    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "honeySystemSource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dispatcher"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceSettings"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceInfo"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "widgetProviderUtils"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldf/f;->e:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p2, p0, Ldf/f;->h:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p3, p0, Ldf/f;->i:Landroid/content/Context;

    iput-object p4, p0, Ldf/f;->j:Lkotlinx/coroutines/CoroutineScope;

    iput-object p5, p0, Ldf/f;->k:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p6, p0, Ldf/f;->l:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p7, p0, Ldf/f;->m:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object p8, p0, Ldf/f;->n:Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    const-string p1, "WidgetListRepositoryImpl"

    iput-object p1, p0, Ldf/f;->o:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ldf/f;->p:Ljava/util/ArrayList;

    return-void
.end method

.method public static final synthetic a(Ldf/f;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Ldf/f;->h(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic b(Ldf/f;Ljava/util/Map;)Ljava/util/List;
    .locals 0

    invoke-virtual {p0, p1}, Ldf/f;->i(Ljava/util/Map;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final c(Ldf/f;)Landroid/graphics/drawable/Drawable;
    .locals 3

    iget-object p0, p0, Ldf/f;->i:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f080407

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const/16 v1, 0x30

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->semGetDrawableForIconTray(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const-string v0, "context.packageManager.s\u2026N_MASK_SQUIRCLE\n        )"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static final d(Ldf/f;Ljava/util/Map;Ljava/util/LinkedHashMap;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, Ldf/d;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Ldf/d;

    iget v3, v2, Ldf/d;->q:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Ldf/d;->q:I

    goto :goto_0

    :cond_0
    new-instance v2, Ldf/d;

    invoke-direct {v2, v0, v1}, Ldf/d;-><init>(Ldf/f;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Ldf/d;->o:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Ldf/d;->q:I

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v4, :cond_5

    if-eq v4, v9, :cond_4

    if-eq v4, v8, :cond_3

    if-eq v4, v7, :cond_2

    if-ne v4, v6, :cond_1

    iget-object v0, v2, Ldf/d;->m:Ljava/lang/Object;

    check-cast v0, Ljava/lang/CharSequence;

    iget-object v4, v2, Ldf/d;->l:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    iget-object v8, v2, Ldf/d;->k:Ljava/lang/Object;

    check-cast v8, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v9, v2, Ldf/d;->j:Ljava/lang/Object;

    check-cast v9, Ljava/util/Map$Entry;

    iget-object v10, v2, Ldf/d;->i:Ljava/lang/Object;

    check-cast v10, Ljava/util/Iterator;

    iget-object v11, v2, Ldf/d;->h:Ljava/lang/Object;

    check-cast v11, Ljava/util/ArrayList;

    iget-object v12, v2, Ldf/d;->e:Ldf/f;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v17, v0

    move v14, v6

    move-object/from16 v16, v8

    move-object v0, v12

    move-object v6, v4

    :goto_1
    move-object v4, v2

    move-object v2, v11

    goto/16 :goto_a

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v2, Ldf/d;->l:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    iget-object v4, v2, Ldf/d;->k:Ljava/lang/Object;

    check-cast v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v8, v2, Ldf/d;->j:Ljava/lang/Object;

    check-cast v8, Ljava/util/Map$Entry;

    iget-object v9, v2, Ldf/d;->i:Ljava/lang/Object;

    check-cast v9, Ljava/util/Iterator;

    iget-object v10, v2, Ldf/d;->h:Ljava/lang/Object;

    check-cast v10, Ljava/util/ArrayList;

    iget-object v11, v2, Ldf/d;->e:Ldf/f;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v12, v11

    move-object v11, v10

    move-object v10, v9

    move-object v9, v8

    move-object v8, v4

    move-object v4, v0

    goto/16 :goto_9

    :cond_3
    iget-object v0, v2, Ldf/d;->n:Ljava/lang/CharSequence;

    iget-object v4, v2, Ldf/d;->m:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    iget-object v10, v2, Ldf/d;->l:Ljava/lang/Object;

    check-cast v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v11, v2, Ldf/d;->k:Ljava/lang/Object;

    check-cast v11, Ljava/util/Map$Entry;

    iget-object v12, v2, Ldf/d;->j:Ljava/lang/Object;

    check-cast v12, Ljava/util/Iterator;

    iget-object v13, v2, Ldf/d;->i:Ljava/lang/Object;

    check-cast v13, Ljava/util/ArrayList;

    iget-object v14, v2, Ldf/d;->h:Ljava/lang/Object;

    check-cast v14, Ljava/util/Map;

    iget-object v15, v2, Ldf/d;->e:Ldf/f;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v16, v2

    move-object/from16 v18, v3

    move-object v6, v4

    move-object v9, v11

    move-object v4, v12

    move-object v3, v13

    move-object v2, v14

    move-object v11, v0

    move-object v0, v15

    goto/16 :goto_6

    :cond_4
    iget-object v0, v2, Ldf/d;->m:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    iget-object v4, v2, Ldf/d;->l:Ljava/lang/Object;

    check-cast v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v10, v2, Ldf/d;->k:Ljava/lang/Object;

    check-cast v10, Ljava/util/Map$Entry;

    iget-object v11, v2, Ldf/d;->j:Ljava/lang/Object;

    check-cast v11, Ljava/util/Iterator;

    iget-object v12, v2, Ldf/d;->i:Ljava/lang/Object;

    check-cast v12, Ljava/util/ArrayList;

    iget-object v13, v2, Ldf/d;->h:Ljava/lang/Object;

    check-cast v13, Ljava/util/Map;

    iget-object v14, v2, Ldf/d;->e:Ldf/f;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v22, v4

    move-object v4, v0

    move-object v0, v11

    move-object v11, v10

    move-object/from16 v10, v22

    goto/16 :goto_4

    :cond_5
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, v0, Ldf/f;->n:Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->parseConvertWidget()Ljava/util/ArrayList;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;

    iget-object v11, v0, Ldf/f;->p:Ljava/util/ArrayList;

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->getDrawable()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->getLabel()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v12, v13, v10}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->getConvertWidgetData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_6
    invoke-interface/range {p1 .. p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v4, v2

    move-object v10, v3

    move-object/from16 v2, p3

    move-object v3, v1

    move-object/from16 v1, p2

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v0, v4, Ldf/d;->e:Ldf/f;

    iput-object v1, v4, Ldf/d;->h:Ljava/lang/Object;

    iput-object v2, v4, Ldf/d;->i:Ljava/lang/Object;

    iput-object v3, v4, Ldf/d;->j:Ljava/lang/Object;

    iput-object v11, v4, Ldf/d;->k:Ljava/lang/Object;

    iput-object v12, v4, Ldf/d;->l:Ljava/lang/Object;

    iput-object v2, v4, Ldf/d;->m:Ljava/lang/Object;

    iput-object v5, v4, Ldf/d;->n:Ljava/lang/CharSequence;

    iput v9, v4, Ldf/d;->q:I

    invoke-virtual {v0, v13, v4}, Ldf/f;->l(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v13

    if-ne v13, v10, :cond_7

    goto/16 :goto_b

    :cond_7
    move-object v14, v0

    move-object v0, v3

    move-object v3, v10

    move-object v10, v12

    move-object v12, v2

    move-object v2, v4

    move-object v4, v12

    move-object/from16 v22, v13

    move-object v13, v1

    move-object/from16 v1, v22

    :goto_4
    check-cast v1, Ljava/lang/CharSequence;

    iget-object v15, v14, Ldf/f;->n:Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    iget-object v9, v14, Ldf/f;->p:Ljava/util/ArrayList;

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v6, v16

    check-cast v6, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v14, v2, Ldf/d;->e:Ldf/f;

    iput-object v13, v2, Ldf/d;->h:Ljava/lang/Object;

    iput-object v12, v2, Ldf/d;->i:Ljava/lang/Object;

    iput-object v0, v2, Ldf/d;->j:Ljava/lang/Object;

    iput-object v11, v2, Ldf/d;->k:Ljava/lang/Object;

    iput-object v10, v2, Ldf/d;->l:Ljava/lang/Object;

    iput-object v4, v2, Ldf/d;->m:Ljava/lang/Object;

    iput-object v1, v2, Ldf/d;->n:Ljava/lang/CharSequence;

    iput v8, v2, Ldf/d;->q:I

    invoke-virtual {v15, v9, v6, v2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->loadWidgetListIcon(Ljava/util/ArrayList;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v3, :cond_8

    :goto_5
    move-object v10, v3

    goto/16 :goto_b

    :cond_8
    move-object/from16 v16, v2

    move-object/from16 v18, v3

    move-object v9, v11

    move-object v3, v12

    move-object v2, v13

    move-object v11, v1

    move-object v1, v6

    move-object v6, v4

    move-object v4, v0

    move-object v0, v14

    :goto_6
    move-object v12, v1

    check-cast v12, Landroid/graphics/drawable/Drawable;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Ldf/f;->h(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v13

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    const/4 v15, 0x0

    new-instance v1, Lcom/honeyspace/ui/common/widget/WidgetListData;

    move-object v9, v1

    invoke-direct/range {v9 .. v15}, Lcom/honeyspace/ui/common/widget/WidgetListData;-><init>(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Ljava/util/ArrayList;Ljava/util/ArrayList;I)V

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object/from16 v4, v16

    move-object/from16 v10, v18

    const/4 v6, 0x4

    const/4 v9, 0x1

    goto/16 :goto_3

    :cond_9
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v3, v10

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v10

    invoke-static {v11, v10}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a

    goto :goto_8

    :cond_b
    move-object v9, v5

    :goto_8
    check-cast v9, Lcom/honeyspace/ui/common/widget/WidgetListData;

    if-eqz v9, :cond_c

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getShortcutData()Ljava/util/ArrayList;

    move-result-object v8

    if-eqz v8, :cond_c

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-static {v6}, Ldf/f;->g(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_7

    :cond_c
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v0, v4, Ldf/d;->e:Ldf/f;

    iput-object v2, v4, Ldf/d;->h:Ljava/lang/Object;

    iput-object v1, v4, Ldf/d;->i:Ljava/lang/Object;

    iput-object v6, v4, Ldf/d;->j:Ljava/lang/Object;

    iput-object v8, v4, Ldf/d;->k:Ljava/lang/Object;

    iput-object v2, v4, Ldf/d;->l:Ljava/lang/Object;

    iput-object v5, v4, Ldf/d;->m:Ljava/lang/Object;

    iput-object v5, v4, Ldf/d;->n:Ljava/lang/CharSequence;

    iput v7, v4, Ldf/d;->q:I

    invoke-virtual {v0, v9, v4}, Ldf/f;->l(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v3, :cond_d

    goto/16 :goto_5

    :cond_d
    move-object v12, v0

    move-object v10, v1

    move-object v11, v2

    move-object v1, v9

    move-object v9, v6

    move-object v2, v4

    move-object v4, v11

    :goto_9
    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    iget-object v1, v12, Ldf/f;->n:Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    iget-object v6, v12, Ldf/f;->p:Ljava/util/ArrayList;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v12, v2, Ldf/d;->e:Ldf/f;

    iput-object v11, v2, Ldf/d;->h:Ljava/lang/Object;

    iput-object v10, v2, Ldf/d;->i:Ljava/lang/Object;

    iput-object v9, v2, Ldf/d;->j:Ljava/lang/Object;

    iput-object v8, v2, Ldf/d;->k:Ljava/lang/Object;

    iput-object v4, v2, Ldf/d;->l:Ljava/lang/Object;

    iput-object v0, v2, Ldf/d;->m:Ljava/lang/Object;

    const/4 v14, 0x4

    iput v14, v2, Ldf/d;->q:I

    invoke-virtual {v1, v6, v13, v2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->loadWidgetListIcon(Ljava/util/ArrayList;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_e

    goto/16 :goto_5

    :cond_e
    move-object/from16 v17, v0

    move-object v6, v4

    move-object/from16 v16, v8

    move-object v0, v12

    goto/16 :goto_1

    :goto_a
    move-object/from16 v18, v1

    check-cast v18, Landroid/graphics/drawable/Drawable;

    new-instance v19, Ljava/util/ArrayList;

    invoke-direct/range {v19 .. v19}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Ldf/f;->g(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v20

    const/16 v21, 0x0

    new-instance v1, Lcom/honeyspace/ui/common/widget/WidgetListData;

    move-object v15, v1

    invoke-direct/range {v15 .. v21}, Lcom/honeyspace/ui/common/widget/WidgetListData;-><init>(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Ljava/util/ArrayList;Ljava/util/ArrayList;I)V

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v1, v10

    goto/16 :goto_7

    :cond_f
    move-object v10, v2

    :goto_b
    return-object v10
.end method

.method public static e(Landroid/app/prediction/AppTarget;)Z
    .locals 3

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_EASY_MODE_WIDGET()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/app/prediction/AppTarget;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/prediction/AppTarget;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v2, "."

    invoke-static {p0, v2}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Landroid/content/ComponentName;

    const-string v1, "com.sec.android.app.launcher"

    const-string v2, "com.sec.android.app.launcher."

    invoke-direct {p0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static f(Landroid/app/prediction/AppTarget;Ljava/util/Map;Lcom/honeyspace/sdk/database/entity/ItemData;)Z
    .locals 5

    new-instance v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v1, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/app/prediction/AppTarget;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/prediction/AppTarget;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "."

    invoke-static {v3, v4}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/prediction/AppTarget;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    const-string v2, "item.user"

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/appwidget/AppWidgetProviderInfo;

    iget-object p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "widgetItem.provider.className"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static g(Ljava/util/List;)Ljava/util/ArrayList;
    .locals 8

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroid/content/pm/LauncherActivityInfo;

    new-instance v1, Lcom/honeyspace/ui/common/widget/ShortcutData;

    invoke-virtual {v3}, Landroid/content/pm/LauncherActivityInfo;->getLabel()Ljava/lang/CharSequence;

    move-result-object v4

    const-string v2, "it.label"

    invoke-static {v4, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/ui/common/widget/ShortcutData;-><init>(Landroid/content/pm/LauncherActivityInfo;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILkotlin/jvm/internal/f;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public static h(Ljava/util/List;)Ljava/util/ArrayList;
    .locals 3

    invoke-static {p0}, Lnm/m;->G0(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/appwidget/AppWidgetProviderInfo;

    new-instance v2, Lcom/honeyspace/ui/common/widget/WidgetData;

    invoke-direct {v2, v1}, Lcom/honeyspace/ui/common/widget/WidgetData;-><init>(Landroid/appwidget/AppWidgetProviderInfo;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ldf/f;->o:Ljava/lang/String;

    return-object p0
.end method

.method public final i(Ljava/util/Map;)Ljava/util/List;
    .locals 11

    iget-object v0, p0, Ldf/f;->e:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemSource;->getPredictionDataSource()Lcom/honeyspace/sdk/source/PredictionDataSource;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/PredictionDataSource;->getPredictionData(I)Ljava/util/List;

    move-result-object v0

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Landroid/app/prediction/AppTarget;

    invoke-virtual {v5}, Landroid/app/prediction/AppTarget;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Landroid/app/prediction/AppTarget;

    invoke-virtual {v4}, Landroid/app/prediction/AppTarget;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v5, :cond_6

    invoke-virtual {v4}, Landroid/app/prediction/AppTarget;->getClassName()Ljava/lang/String;

    move-result-object v5

    const-string v7, "@instantapp"

    invoke-static {v5, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    new-instance v5, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v7, Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/app/prediction/AppTarget;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4}, Landroid/app/prediction/AppTarget;->getPackageName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "."

    invoke-static {v9, v10}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/app/prediction/AppTarget;->getUser()Landroid/os/UserHandle;

    move-result-object v8

    const-string v9, "it.user"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v5, v7, v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-interface {p1, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    iget-object v5, p0, Ldf/f;->h:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-interface {v5, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ItemType;)Ljava/util/List;

    move-result-object v5

    instance-of v7, v5, Ljava/util/Collection;

    if-eqz v7, :cond_3

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_2

    :cond_3
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-static {v4, p1, v7}, Ldf/f;->f(Landroid/app/prediction/AppTarget;Ljava/util/Map;Lcom/honeyspace/sdk/database/entity/ItemData;)Z

    move-result v7

    if-eqz v7, :cond_4

    move v5, v1

    goto :goto_3

    :cond_5
    :goto_2
    move v5, v6

    :goto_3
    if-nez v5, :cond_6

    invoke-static {v4}, Ldf/f;->e(Landroid/app/prediction/AppTarget;)Z

    move-result v4

    if-nez v4, :cond_6

    move v6, v1

    :cond_6
    if-eqz v6, :cond_2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :cond_7
    sget-object p0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x3

    goto :goto_4

    :cond_8
    const/4 p0, 0x2

    :goto_4
    invoke-static {v0, p0}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final j()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Ldf/f;->i:Landroid/content/Context;

    return-object p0
.end method

.method public final k()Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;
    .locals 0

    iget-object p0, p0, Ldf/f;->oneUiSpanSupporter:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "oneUiSpanSupporter"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final l(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    instance-of v0, p2, Ldf/e;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Ldf/e;

    iget v1, v0, Ldf/e;->i:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldf/e;->i:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldf/e;

    invoke-direct {v0, p0, p2}, Ldf/e;-><init>(Ldf/f;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Ldf/e;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ldf/e;->i:I

    const-string v3, ""

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Ldf/f;->p:Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;->getComponent()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_1

    :cond_5
    const/4 v2, 0x0

    :goto_1
    check-cast v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;->getLabel()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6
    iget-object p0, p0, Ldf/f;->e:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v6

    invoke-interface {p2, v2, v6}, Lcom/honeyspace/sdk/source/IconSource;->getPackageKey(Ljava/lang/String;Landroid/os/UserHandle;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p2

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p0

    iput v5, v0, Ldf/e;->i:I

    const/4 p1, 0x0

    invoke-interface {p0, v6, p1, v0}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_8

    return-object v1

    :cond_8
    :goto_2
    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz p2, :cond_a

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object p0

    if-nez p0, :cond_9

    goto :goto_3

    :cond_9
    move-object v3, p0

    :cond_a
    :goto_3
    return-object v3

    :cond_b
    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p0

    iput v4, v0, Ldf/e;->i:I

    invoke-interface {p0, p2, v5, v0}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_c

    return-object v1

    :cond_c
    :goto_4
    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz p2, :cond_e

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object p0

    if-nez p0, :cond_d

    goto :goto_5

    :cond_d
    move-object v3, p0

    :cond_e
    :goto_5
    return-object v3
.end method
