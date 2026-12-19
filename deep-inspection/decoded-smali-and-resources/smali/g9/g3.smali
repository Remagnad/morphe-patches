.class public final Lg9/g3;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Lf9/k2;

.field public l:I


# direct methods
.method public constructor <init>(Lf9/k2;Ljava/lang/String;)V
    .locals 1

    const-string v0, "tipCardDataManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keyword"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "SUGGESTED_TIPCARD"

    invoke-direct {p0, v0, p2}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lg9/g3;->k:Lf9/k2;

    return-void
.end method


# virtual methods
.method public final d(Lg9/v;)Ljava/lang/Object;
    .locals 6

    iget-object v0, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lg9/f3;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lg9/f3;-><init>(Lg9/g3;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object p0, p0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11

    new-instance p1, Lc9/w0;

    iget-object p2, p0, Lg9/f0;->h:Ljava/lang/String;

    const-string v0, "SUGGESTED_TIPCARD"

    invoke-direct {p1, v0, p2}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iget-object p0, p0, Lg9/g3;->k:Lf9/k2;

    iget-object v0, p0, Lf9/k2;->a:Landroid/content/Context;

    const-string v1, "pref_default"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "key_search_target_tip_confirmed"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "dexModeHelper"

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v3, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "key_search_target_tip_displayed"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_2

    :cond_1
    invoke-static {}, Lf9/o;->a()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lf9/k2;->dexModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->isStandAloneMode()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lf9/k2;->dexModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->isDualMode()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    move v0, v2

    goto :goto_1

    :cond_4
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_5
    :goto_0
    move v0, v6

    :goto_1
    if-eqz v0, :cond_6

    :goto_2
    move v0, v2

    goto :goto_3

    :cond_6
    move v0, v6

    :goto_3
    if-eqz v0, :cond_7

    new-instance v0, Lc9/z;

    invoke-direct {v0}, Lc9/z;-><init>()V

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    invoke-static {}, Lf9/o;->c()Z

    move-result v0

    const-string v3, "key_oem_pregrant_confirmed"

    const-string v7, "BRANCH"

    const-string v8, "pref_search_locations"

    iget-object v9, p0, Lf9/k2;->a:Landroid/content/Context;

    if-nez v0, :cond_8

    goto :goto_7

    :cond_8
    invoke-virtual {v9, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v10, "branch_key_feature_disabled_state"

    invoke-interface {v0, v10, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_7

    :cond_9
    invoke-virtual {v9, v8, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, v7, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_7

    :cond_a
    invoke-virtual {v9, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_7

    :cond_b
    invoke-virtual {v9, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v10, "no_times_branch_disabled_permission_shown"

    invoke-interface {v0, v10, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iget v10, p0, Lf9/k2;->b:I

    if-le v0, v10, :cond_c

    move v0, v6

    goto :goto_4

    :cond_c
    move v0, v2

    :goto_4
    if-eqz v0, :cond_d

    goto :goto_7

    :cond_d
    iget-object v0, p0, Lf9/k2;->dexModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->isStandAloneMode()Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lf9/k2;->dexModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->isDualMode()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_5

    :cond_e
    move v0, v2

    goto :goto_6

    :cond_f
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_10
    :goto_5
    move v0, v6

    :goto_6
    if-eqz v0, :cond_11

    :goto_7
    move v0, v2

    goto :goto_8

    :cond_11
    move v0, v6

    :goto_8
    if-eqz v0, :cond_12

    new-instance p0, Lc9/f;

    invoke-direct {p0}, Lc9/f;-><init>()V

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_12
    invoke-virtual {v9, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v4, "key_oem_pregrant_visible_count"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iget p0, p0, Lf9/k2;->c:I

    if-lt v0, p0, :cond_13

    move p0, v6

    goto :goto_9

    :cond_13
    move p0, v2

    :goto_9
    if-eqz p0, :cond_14

    goto :goto_a

    :cond_14
    invoke-virtual {v9, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_15

    goto :goto_a

    :cond_15
    invoke-virtual {v9, v8, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, v7, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_16

    goto :goto_a

    :cond_16
    move v2, v6

    :goto_a
    if-eqz v2, :cond_17

    new-instance p0, Lc9/c0;

    invoke-direct {p0}, Lc9/c0;-><init>()V

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_17
    :goto_b
    iget-object p0, p1, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_18
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_19
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method
