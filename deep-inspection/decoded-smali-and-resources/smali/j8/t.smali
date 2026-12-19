.class public final Lj8/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public final i:Ljava/util/HashMap;

.field public final j:Ljava/lang/String;

.field public final k:Lmm/j;

.field public final l:Lkotlinx/coroutines/CoroutineScope;

.field public final m:Ljava/util/List;

.field public n:Ljava/util/List;

.field public final o:Ljava/util/HashMap;

.field public p:I

.field public q:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/HashMap;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj8/t;->e:Landroid/content/Context;

    iput-object p2, p0, Lj8/t;->h:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object p3, p0, Lj8/t;->i:Ljava/util/HashMap;

    const-string p2, "HomeLayoutRestoreParser"

    iput-object p2, p0, Lj8/t;->j:Ljava/lang/String;

    new-instance p2, Lg1/y;

    const/16 p3, 0x12

    invoke-direct {p2, p3, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lj8/t;->k:Lmm/j;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p2

    iput-object p2, p0, Lj8/t;->l:Lkotlinx/coroutines/CoroutineScope;

    sget-object p2, Ldagger/hilt/android/EntryPointAccessors;->INSTANCE:Ldagger/hilt/android/EntryPointAccessors;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "context.applicationContext"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-class p2, Lj8/m;

    invoke-static {p1, p2}, Ldagger/hilt/android/EntryPointAccessors;->fromApplication(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj8/m;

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

    iput-object p1, p0, Lj8/t;->m:Ljava/util/List;

    sget-object p1, Lnm/o;->e:Lnm/o;

    iput-object p1, p0, Lj8/t;->n:Ljava/util/List;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lj8/t;->o:Ljava/util/HashMap;

    const/4 p1, -0x1

    iput p1, p0, Lj8/t;->p:I

    iput p1, p0, Lj8/t;->q:I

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
.method public final a(Lj8/h0;)I
    .locals 0

    iget-object p0, p0, Lj8/t;->o:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final b(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Z)V
    .locals 9

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sget-object v1, Lj8/h0;->i:Lj8/h0;

    sget-object v2, Lj8/h0;->e:Lj8/h0;

    sget-object v3, Lj8/h0;->h:Lj8/h0;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const-string v6, ","

    const/4 v7, 0x4

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_9

    :sswitch_0
    const-string v0, "ScreenIndex"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_9

    :cond_0
    invoke-virtual {p0, p2, v2, p3}, Lj8/t;->d(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto/16 :goto_9

    :sswitch_1
    const-string p3, "FolderGrid"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_9

    :cond_1
    invoke-virtual {p0, p2, v2}, Lj8/t;->e(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;)V

    goto/16 :goto_9

    :sswitch_2
    const-string v0, "ScreenIndex_easy"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_9

    :cond_2
    invoke-virtual {p0, p2, v1, p3}, Lj8/t;->d(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto/16 :goto_9

    :sswitch_3
    const-string p3, "expand_hotseat_size"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_9

    :cond_3
    iget-object p1, p0, Lj8/t;->m:Ljava/util/List;

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;->getEnabled()Z

    move-result p1

    if-nez p1, :cond_4

    sget-object p1, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/BnrUtils;->getNeedToRestoreHomeup()Z

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_9

    :cond_4
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p1

    if-eq p1, v7, :cond_5

    goto/16 :goto_9

    :cond_5
    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result p3

    if-eqz p3, :cond_7

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_TASKBAR()Z

    move-result p3

    if-eqz p3, :cond_7

    iget-object p3, p0, Lj8/t;->k:Lmm/j;

    invoke-virtual {p3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getTASK_BAR_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p3, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p3

    invoke-interface {p3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    if-nez p3, :cond_6

    goto :goto_0

    :cond_6
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    if-ne p3, v4, :cond_7

    move p3, v4

    goto :goto_1

    :cond_7
    :goto_0
    move p3, v5

    :goto_1
    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    const/16 v2, 0xe

    const/16 v3, 0x8

    iget-object v6, p0, Lj8/t;->e:Landroid/content/Context;

    if-eqz p3, :cond_8

    move p3, v3

    goto :goto_4

    :cond_8
    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result p3

    if-eqz p3, :cond_9

    invoke-static {v6}, Lj8/l;->c(Landroid/content/Context;)D

    move-result-wide v7

    cmpl-double p3, v7, v0

    if-ltz p3, :cond_9

    move p3, v4

    goto :goto_2

    :cond_9
    move p3, v5

    :goto_2
    if-eqz p3, :cond_a

    move p3, v2

    goto :goto_4

    :cond_a
    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result p3

    if-nez p3, :cond_c

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result p3

    if-eqz p3, :cond_b

    goto :goto_3

    :cond_b
    const/16 p3, 0x9

    goto :goto_4

    :cond_c
    :goto_3
    const/16 p3, 0xc

    :goto_4
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    new-instance v7, Lkotlin/jvm/internal/x;

    invoke-direct {v7}, Lkotlin/jvm/internal/x;-><init>()V

    if-le p3, p2, :cond_d

    move p3, p2

    :cond_d
    iput p3, v7, Lkotlin/jvm/internal/x;->e:I

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result p2

    if-eqz p2, :cond_e

    invoke-static {v6}, Lj8/l;->c(Landroid/content/Context;)D

    move-result-wide p2

    cmpl-double p2, p2, v0

    if-ltz p2, :cond_e

    goto :goto_5

    :cond_e
    move v4, v5

    :goto_5
    if-eqz v4, :cond_f

    goto :goto_7

    :cond_f
    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result p2

    if-nez p2, :cond_11

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result p1

    if-eqz p1, :cond_10

    goto :goto_6

    :cond_10
    const/4 v2, 0x5

    goto :goto_7

    :cond_11
    :goto_6
    move v2, v3

    :goto_7
    iget p1, v7, Lkotlin/jvm/internal/x;->e:I

    if-gt p1, v2, :cond_12

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Expanded hotseat same or smaller than default hotseat sizetherefore restoring to default hotseat size: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput v2, v7, Lkotlin/jvm/internal/x;->e:I

    :cond_12
    iget p1, v7, Lkotlin/jvm/internal/x;->e:I

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "restore ExpandHotseatCount : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lj8/t;->l:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lj8/o;

    const/4 p1, 0x0

    invoke-direct {v3, p0, v7, p1}, Lj8/o;-><init>(Lj8/t;Lkotlin/jvm/internal/x;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto/16 :goto_9

    :sswitch_4
    const-string v0, "Columns_homeOnly"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_13

    goto/16 :goto_9

    :cond_13
    invoke-virtual {p0, p2, v3, p3}, Lj8/t;->c(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto/16 :goto_9

    :sswitch_5
    const-string p3, "home_grid_list"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_14

    goto/16 :goto_9

    :cond_14
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p1

    if-eq p1, v7, :cond_15

    goto/16 :goto_9

    :cond_15
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    const-string p2, "grids"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_16

    goto :goto_8

    :cond_16
    move v4, v5

    :goto_8
    if-eqz v4, :cond_17

    goto/16 :goto_9

    :cond_17
    sget-object p2, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/honeyspace/common/utils/BnrUtils;->setHomeGrid(Ljava/util/List;)V

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/BnrUtils;->getHomeGrid()Ljava/util/List;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "restore homeGrid : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_9

    :sswitch_6
    const-string v0, "PageCount_easy"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_18

    goto/16 :goto_9

    :cond_18
    invoke-virtual {p0, p2, v1, p3}, Lj8/t;->f(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto/16 :goto_9

    :sswitch_7
    const-string p3, "category"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_19

    goto/16 :goto_9

    :cond_19
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p1

    if-eq p1, v7, :cond_1a

    goto/16 :goto_9

    :cond_1a
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    const-string p2, "categories"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lj8/t;->n:Ljava/util/List;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "restore category : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_9

    :sswitch_8
    const-string v0, "Rows"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1b

    goto :goto_9

    :cond_1b
    invoke-virtual {p0, p2, v2, p3}, Lj8/t;->g(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto :goto_9

    :sswitch_9
    const-string v0, "PageCount_homeOnly"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    goto :goto_9

    :cond_1c
    invoke-virtual {p0, p2, v3, p3}, Lj8/t;->f(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto :goto_9

    :sswitch_a
    const-string v0, "PageCount"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1d

    goto :goto_9

    :cond_1d
    invoke-virtual {p0, p2, v2, p3}, Lj8/t;->f(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto :goto_9

    :sswitch_b
    const-string v0, "ScreenIndex_homeOnly"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1e

    goto :goto_9

    :cond_1e
    invoke-virtual {p0, p2, v3, p3}, Lj8/t;->d(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto :goto_9

    :sswitch_c
    const-string p3, "FolderGrid_homeOnly"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1f

    goto :goto_9

    :cond_1f
    invoke-virtual {p0, p2, v3}, Lj8/t;->e(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;)V

    goto :goto_9

    :sswitch_d
    const-string v0, "Columns"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_20

    goto :goto_9

    :cond_20
    invoke-virtual {p0, p2, v2, p3}, Lj8/t;->c(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto :goto_9

    :sswitch_e
    const-string v0, "Rows_homeOnly"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_21

    goto :goto_9

    :cond_21
    invoke-virtual {p0, p2, v3, p3}, Lj8/t;->g(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    :goto_9
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x684c1b4f -> :sswitch_e
        -0x642bd043 -> :sswitch_d
        -0x60d70bea -> :sswitch_c
        -0x57d4965c -> :sswitch_b
        -0x556ba060 -> :sswitch_a
        -0x2cca9916 -> :sswitch_9
        0x26f5f9 -> :sswitch_8
        0x302bcfe -> :sswitch_7
        0x4c08141 -> :sswitch_6
        0x25579e97 -> :sswitch_5
        0x3111676d -> :sswitch_4
        0x328a4dd3 -> :sswitch_3
        0x3748f0fb -> :sswitch_2
        0x457110f4 -> :sswitch_1
        0x5f9f83a6 -> :sswitch_0
    .end sparse-switch
.end method

.method public final c(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V
    .locals 2

    if-nez p3, :cond_0

    iget-object p3, p0, Lj8/t;->i:Ljava/util/HashMap;

    invoke-virtual {p3, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p3, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-void

    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p3

    const/4 v0, 0x4

    if-eq p3, v0, :cond_1

    return-void

    :cond_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lj8/t;->q:I

    iget p3, p0, Lj8/t;->p:I

    const/4 v0, -0x1

    if-eq p3, v0, :cond_2

    iget-object v1, p0, Lj8/t;->m:Ljava/util/List;

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-virtual {p0, p1, p3, p2}, Lj8/t;->h(IILcom/honeyspace/sdk/source/PreferenceDataSource;)V

    iput v0, p0, Lj8/t;->q:I

    iput v0, p0, Lj8/t;->p:I

    :cond_2
    return-void
.end method

.method public final d(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V
    .locals 8

    if-nez p3, :cond_0

    iget-object p3, p0, Lj8/t;->i:Ljava/util/HashMap;

    invoke-virtual {p3, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p3, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-void

    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p3

    const/4 v0, 0x4

    if-eq p3, v0, :cond_1

    return-void

    :cond_1
    iget-object p3, p0, Lj8/t;->o:Ljava/util/HashMap;

    invoke-virtual {p3, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    const/4 v0, 0x0

    if-nez p3, :cond_2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    :cond_2
    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    new-instance v1, Lkotlin/jvm/internal/x;

    invoke-direct {v1}, Lkotlin/jvm/internal/x;-><init>()V

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, v1, Lkotlin/jvm/internal/x;->e:I

    if-gez p1, :cond_3

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "restore defaultPage error - "

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput v0, v1, Lkotlin/jvm/internal/x;->e:I

    goto :goto_0

    :cond_3
    if-le p1, p3, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "restore defaultPage error - expect:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", pageCount:"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    add-int/lit8 p3, p3, -0x1

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, v1, Lkotlin/jvm/internal/x;->e:I

    :cond_4
    :goto_0
    iget p1, v1, Lkotlin/jvm/internal/x;->e:I

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "restore defaultPage : "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", index-"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, p0, Lj8/t;->l:Lkotlinx/coroutines/CoroutineScope;

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lj8/n;

    const/4 p1, 0x0

    invoke-direct {v5, p0, p2, v1, p1}, Lj8/n;-><init>(Lj8/t;Lj8/h0;Lkotlin/jvm/internal/x;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final e(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;)V
    .locals 8

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Lkotlin/jvm/internal/z;

    invoke-direct {v0}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    const-string v1, "parser.text"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "this as java.lang.String).toUpperCase(Locale.ROOT)"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, v0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lj8/h0;->h:Lj8/h0;

    const/4 v2, 0x1

    if-ne p2, v1, :cond_1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lj8/t;->n:Ljava/util/List;

    const-string v3, "home"

    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_2

    const-string v1, "3X4"

    iput-object v1, v0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_0
    iget-object v2, p0, Lj8/t;->l:Lkotlinx/coroutines/CoroutineScope;

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lj8/p;

    const/4 v1, 0x0

    invoke-direct {v5, p1, p0, v0, v1}, Lj8/p;-><init>(Ljava/util/List;Lj8/t;Lkotlin/jvm/internal/z;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object p1, p0, Lj8/t;->h:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    iget-object v0, v0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] restore FolderGrid : "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final f(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V
    .locals 1

    if-nez p3, :cond_0

    iget-object p3, p0, Lj8/t;->i:Ljava/util/HashMap;

    invoke-virtual {p3, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p3, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-void

    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p3

    const/4 v0, 0x4

    if-eq p3, v0, :cond_1

    return-void

    :cond_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    iget-object v0, p0, Lj8/t;->o:Ljava/util/HashMap;

    invoke-virtual {v0, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "restore pageCount : "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final g(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V
    .locals 2

    if-nez p3, :cond_0

    iget-object p3, p0, Lj8/t;->i:Ljava/util/HashMap;

    invoke-virtual {p3, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p3, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-void

    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p3

    const/4 v0, 0x4

    if-eq p3, v0, :cond_1

    return-void

    :cond_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lj8/t;->p:I

    iget p3, p0, Lj8/t;->q:I

    const/4 v0, -0x1

    if-eq p3, v0, :cond_2

    iget-object v1, p0, Lj8/t;->m:Ljava/util/List;

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-virtual {p0, p3, p1, p2}, Lj8/t;->h(IILcom/honeyspace/sdk/source/PreferenceDataSource;)V

    iput v0, p0, Lj8/t;->q:I

    iput v0, p0, Lj8/t;->p:I

    :cond_2
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lj8/t;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final h(IILcom/honeyspace/sdk/source/PreferenceDataSource;)V
    .locals 18

    move-object/from16 v3, p0

    move/from16 v0, p2

    new-instance v2, Lkotlin/jvm/internal/x;

    invoke-direct {v2}, Lkotlin/jvm/internal/x;-><init>()V

    move/from16 v1, p1

    iput v1, v2, Lkotlin/jvm/internal/x;->e:I

    new-instance v4, Lkotlin/jvm/internal/x;

    invoke-direct {v4}, Lkotlin/jvm/internal/x;-><init>()V

    iput v0, v4, Lkotlin/jvm/internal/x;->e:I

    iget v1, v2, Lkotlin/jvm/internal/x;->e:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "restoreGrid : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "x"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v5, v3, Lj8/t;->e:Landroid/content/Context;

    iget-object v6, v3, Lj8/t;->h:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v6, v0, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/GridList;->getFoldableCoverGridList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {v5}, Lj8/l;->b(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    :goto_0
    sget-object v13, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    iget v9, v2, Lkotlin/jvm/internal/x;->e:I

    iget v10, v4, Lkotlin/jvm/internal/x;->e:I

    iget-object v11, v3, Lj8/t;->h:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v12, 0x1

    move-object v7, v13

    move-object v8, v0

    invoke-virtual/range {v7 .. v12}, Lcom/honeyspace/common/utils/BnrUtils;->isNeededToRestoreHomeUpGrid(Ljava/util/List;IILcom/honeyspace/sdk/database/field/DisplayType;Z)Z

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x1

    const-string v10, ", "

    const-string v11, "["

    if-eqz v7, :cond_4

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xc

    goto :goto_1

    :cond_1
    const/4 v0, 0x7

    :goto_1
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x4

    if-gt v7, v0, :cond_3

    move v12, v7

    :goto_2
    if-gt v7, v0, :cond_2

    move v13, v7

    :goto_3
    new-instance v14, Landroid/graphics/Point;

    invoke-direct {v14, v12, v13}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v5, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eq v13, v0, :cond_2

    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    :cond_2
    if-eq v12, v0, :cond_3

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_3
    move-object v0, v5

    goto/16 :goto_5

    :cond_4
    invoke-virtual {v13, v6}, Lcom/honeyspace/common/utils/BnrUtils;->needToSetDefaultGrid(Lcom/honeyspace/sdk/database/field/DisplayType;)Z

    move-result v7

    if-eqz v7, :cond_9

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v7

    const/4 v12, 0x6

    const/4 v13, 0x5

    if-eqz v7, :cond_5

    iput v12, v2, Lkotlin/jvm/internal/x;->e:I

    iput v13, v4, Lkotlin/jvm/internal/x;->e:I

    goto :goto_4

    :cond_5
    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {v5}, Lj8/l;->c(Landroid/content/Context;)D

    move-result-wide v14

    const-wide/high16 v16, 0x402c000000000000L    # 14.0

    cmpl-double v0, v14, v16

    if-ltz v0, :cond_6

    move v8, v9

    :cond_6
    if-eqz v8, :cond_7

    const/16 v0, 0x8

    iput v0, v2, Lkotlin/jvm/internal/x;->e:I

    iput v13, v4, Lkotlin/jvm/internal/x;->e:I

    goto :goto_4

    :cond_7
    iput v12, v2, Lkotlin/jvm/internal/x;->e:I

    iput v13, v4, Lkotlin/jvm/internal/x;->e:I

    :cond_8
    :goto_4
    invoke-virtual {v6}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    invoke-interface/range {p3 .. p3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getSharedPreferencesFileName()Ljava/lang/String;

    move-result-object v5

    iget v6, v2, Lkotlin/jvm/internal/x;->e:I

    iget v7, v4, Lkotlin/jvm/internal/x;->e:I

    const-string v8, "] restore default HomeGrid : "

    invoke-static {v11, v0, v8, v5, v10}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v6, v3, Lj8/t;->l:Lkotlinx/coroutines/CoroutineScope;

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lj8/q;

    const/4 v5, 0x0

    move-object v0, v9

    move-object/from16 v1, p3

    move-object/from16 v3, p0

    invoke-direct/range {v0 .. v5}, Lj8/q;-><init>(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/jvm/internal/x;Lj8/t;Lkotlin/jvm/internal/x;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    const/4 v10, 0x0

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move v9, v0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_9
    :goto_5
    new-instance v5, Landroid/graphics/Point;

    iget v7, v2, Lkotlin/jvm/internal/x;->e:I

    iget v12, v4, Lkotlin/jvm/internal/x;->e:I

    invoke-direct {v5, v7, v12}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    iget v5, v2, Lkotlin/jvm/internal/x;->e:I

    iget v7, v4, Lkotlin/jvm/internal/x;->e:I

    const/4 v12, 0x2

    new-array v12, v12, [I

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v13, v8

    move v14, v13

    :catch_0
    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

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
    aget v0, v12, v8

    iput v0, v2, Lkotlin/jvm/internal/x;->e:I

    aget v0, v12, v9

    iput v0, v4, Lkotlin/jvm/internal/x;->e:I

    iget v5, v2, Lkotlin/jvm/internal/x;->e:I

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "findNearestGridSize : "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_d
    invoke-virtual {v6}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    invoke-interface/range {p3 .. p3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getSharedPreferencesFileName()Ljava/lang/String;

    move-result-object v5

    iget v7, v2, Lkotlin/jvm/internal/x;->e:I

    iget v8, v4, Lkotlin/jvm/internal/x;->e:I

    const-string v9, "] restore HomeGrid : "

    invoke-static {v11, v0, v9, v5, v10}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v6, v0, :cond_e

    iget-object v7, v3, Lj8/t;->l:Lkotlinx/coroutines/CoroutineScope;

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lj8/r;

    const/4 v5, 0x0

    move-object v0, v10

    move-object/from16 v1, p3

    move-object/from16 v3, p0

    invoke-direct/range {v0 .. v5}, Lj8/r;-><init>(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/jvm/internal/x;Lj8/t;Lkotlin/jvm/internal/x;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_6

    :cond_e
    iget-object v6, v3, Lj8/t;->l:Lkotlinx/coroutines/CoroutineScope;

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lj8/s;

    const/4 v10, 0x0

    const/4 v5, 0x0

    move-object v0, v9

    move-object/from16 v1, p3

    move-object/from16 v3, p0

    invoke-direct/range {v0 .. v5}, Lj8/s;-><init>(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/jvm/internal/x;Lj8/t;Lkotlin/jvm/internal/x;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    move-object v0, v6

    move-object v1, v7

    move-object v2, v8

    move-object v3, v9

    move-object v5, v10

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_6
    return-void
.end method
