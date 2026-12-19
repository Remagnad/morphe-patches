.class public final Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;
.super Lcom/samsung/android/lib/episode/EpisodeProvider;
.source "SourceFile"


# static fields
.field public static final j:Z


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public final i:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-boolean v0, Le9/c;->c:Z

    sput-boolean v0, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->j:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/samsung/android/lib/episode/EpisodeProvider;-><init>()V

    const-string v0, "SearchBackupAndRestoreProvider"

    iput-object v0, p0, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->e:Ljava/lang/String;

    const-string v0, "Finder"

    iput-object v0, p0, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->h:Ljava/lang/String;

    const-string v0, "2.0"

    iput-object v0, p0, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->i:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/util/LinkedHashMap;
    .locals 5

    if-eqz p0, :cond_2

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v1, Ljava/util/StringTokenizer;

    const-string v2, ","

    invoke-direct {v1, p0, v2}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/StringTokenizer;->countTokens()I

    move-result p0

    if-lez p0, :cond_2

    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v2, "="

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_0

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_0

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {v0, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static b(ILjava/lang/String;Z)Lcom/samsung/android/lib/episode/Scene$Builder;
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    move p2, v0

    goto :goto_0

    :cond_0
    move p2, v1

    :goto_0
    new-instance v2, Lcom/samsung/android/lib/episode/Scene$Builder;

    invoke-direct {v2, p1}, Lcom/samsung/android/lib/episode/Scene$Builder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/samsung/android/lib/episode/Scene$Builder;->setValue(Ljava/lang/Object;)Lcom/samsung/android/lib/episode/Scene$Builder;

    move-result-object p1

    if-ne p2, p0, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    invoke-virtual {p1, v0}, Lcom/samsung/android/lib/episode/Scene$Builder;->setDefault(Z)Lcom/samsung/android/lib/episode/Scene$Builder;

    move-result-object p0

    const-string p1, "Builder(key)\n           \u2026chStatus == defaultValue)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public final call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 7

    const-string v0, "method"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "insertPreference"

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p3, :cond_0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lj9/c;

    const/4 p1, 0x0

    invoke-direct {v4, p0, p3, p1}, Lj9/c;-><init>(Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-object v0

    :cond_1
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/android/lib/episode/EpisodeProvider;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public final getKeySet()Ljava/util/List;
    .locals 1

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const-string v0, "/Finder/Settings/ShowSuggestedApps"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "/Finder/Settings/ShowSearchSuggestions"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "/Finder/Settings/ShowSettingsSuggestions"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "/Finder/Settings/ShowDownloadsAndScreenshots"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "/Finder/Settings/ShowSearchHistory"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "/Finder/Settings/ShowHiddenApps"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "/Finder/Settings/AddFinderIcon"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "/Finder/Settings/ShowAppOptionsSearches"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "/Finder/Settings/ManageApps"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-boolean v0, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->j:Z

    if-eqz v0, :cond_0

    const-string v0, "/Finder/Settings/SearchHistoryKeywords"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "/Finder/Settings/AppLaunchHistory"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object p0
.end method

.method public final getUID()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final getValues(Ljava/util/List;)Ljava/util/List;
    .locals 9

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    const-string v2, "getValues() called : "

    invoke-static {v2, v1}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->e:Ljava/lang/String;

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_14

    if-eqz p1, :cond_14

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    sget-boolean v4, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->j:Z

    const/4 v5, 0x0

    const-string v6, "pref_default"

    const/4 v7, 0x1

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_8

    :sswitch_0
    const-string v3, "/Finder/Settings/ManageApps"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto/16 :goto_8

    :cond_2
    new-instance v5, Lcom/samsung/android/lib/episode/Scene$Builder;

    invoke-direct {v5, v2}, Lcom/samsung/android/lib/episode/Scene$Builder;-><init>(Ljava/lang/String;)V

    const-string v2, "pref_search_locations"

    invoke-virtual {p0, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_13

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    xor-int/2addr v3, v7

    if-eqz v3, :cond_13

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_3

    move v8, v7

    goto :goto_3

    :cond_3
    move v8, v0

    :goto_3
    if-eqz v8, :cond_4

    const-string v8, ","

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "="

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_5
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_6

    move v3, v7

    goto :goto_4

    :cond_6
    move v3, v0

    :goto_4
    if-ne v3, v7, :cond_7

    goto :goto_5

    :cond_7
    move v7, v0

    :goto_5
    if-eqz v7, :cond_13

    invoke-virtual {v5, v2}, Lcom/samsung/android/lib/episode/Scene$Builder;->setValue(Ljava/lang/Object;)Lcom/samsung/android/lib/episode/Scene$Builder;

    goto/16 :goto_8

    :sswitch_1
    const-string v3, "/Finder/Settings/ShowSuggestedApps"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-virtual {p0, v6, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "show_suggestion_apps"

    invoke-interface {v3, v4, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v7, v2, v3}, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->b(ILjava/lang/String;Z)Lcom/samsung/android/lib/episode/Scene$Builder;

    move-result-object v5

    goto/16 :goto_8

    :sswitch_2
    const-string v3, "/Finder/Settings/ShowSearchHistory"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    goto/16 :goto_8

    :cond_8
    invoke-virtual {p0, v6, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "show_search_history"

    invoke-interface {v3, v4, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v7, v2, v3}, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->b(ILjava/lang/String;Z)Lcom/samsung/android/lib/episode/Scene$Builder;

    move-result-object v5

    goto/16 :goto_8

    :sswitch_3
    const-string v3, "/Finder/Settings/ShowSettingsSuggestions"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    goto/16 :goto_8

    :cond_9
    invoke-virtual {p0, v6, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "show_suggested_settings"

    invoke-interface {v3, v4, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v7, v2, v3}, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->b(ILjava/lang/String;Z)Lcom/samsung/android/lib/episode/Scene$Builder;

    move-result-object v5

    goto/16 :goto_8

    :sswitch_4
    const-string v3, "/Finder/Settings/AppLaunchHistory"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    goto/16 :goto_8

    :cond_a
    if-eqz v4, :cond_13

    new-instance v5, Lcom/samsung/android/lib/episode/Scene$Builder;

    invoke-direct {v5, v2}, Lcom/samsung/android/lib/episode/Scene$Builder;-><init>(Ljava/lang/String;)V

    const-string v2, "pref_app_search_history"

    invoke-virtual {p0, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type java.util.HashMap<kotlin.String, kotlin.Long>{ kotlin.collections.TypeAliasesKt.HashMap<kotlin.String, kotlin.Long> }"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/util/HashMap;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    xor-int/2addr v3, v7

    if-eqz v3, :cond_13

    new-instance v3, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider$getValues$1$1$sceneBuilder$typeToken$1;

    invoke-direct {v3}, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider$getValues$1$1$sceneBuilder$typeToken$1;-><init>()V

    invoke-virtual {v3}, Lcom/google/gson/reflect/TypeToken;->getType()Ljava/lang/reflect/Type;

    move-result-object v3

    new-instance v4, Lcom/google/gson/j;

    invoke-direct {v4}, Lcom/google/gson/j;-><init>()V

    new-instance v6, Ljava/io/StringWriter;

    invoke-direct {v6}, Ljava/io/StringWriter;-><init>()V

    :try_start_0
    invoke-virtual {v4, v6}, Lcom/google/gson/j;->f(Ljava/io/Writer;)Lc8/b;

    move-result-object v8

    invoke-virtual {v4, v2, v3, v8}, Lcom/google/gson/j;->i(Ljava/lang/Object;Ljava/lang/reflect/Type;Lc8/b;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v6}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2, v7}, Lcom/samsung/android/lib/episode/Scene$Builder;->setValue(Ljava/lang/Object;Z)Lcom/samsung/android/lib/episode/Scene$Builder;

    goto/16 :goto_8

    :catch_0
    move-exception p0

    new-instance p1, Lcom/google/gson/n;

    invoke-direct {p1, p0}, Lcom/google/gson/n;-><init>(Ljava/lang/Exception;)V

    throw p1

    :sswitch_5
    const-string v3, "/Finder/Settings/ShowAppOptionsSearches"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    goto/16 :goto_8

    :cond_b
    invoke-virtual {p0, v6, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "show_app_options_searches"

    invoke-interface {v3, v4, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v7, v2, v3}, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->b(ILjava/lang/String;Z)Lcom/samsung/android/lib/episode/Scene$Builder;

    move-result-object v5

    goto/16 :goto_8

    :sswitch_6
    const-string v3, "/Finder/Settings/ShowHiddenApps"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    goto/16 :goto_8

    :cond_c
    invoke-virtual {p0, v6, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "show_hidden_apps"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v0, v2, v3}, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->b(ILjava/lang/String;Z)Lcom/samsung/android/lib/episode/Scene$Builder;

    move-result-object v5

    goto :goto_8

    :sswitch_7
    const-string v3, "/Finder/Settings/ShowSearchSuggestions"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    goto :goto_8

    :cond_d
    invoke-virtual {p0, v6, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "show_search_suggestions"

    invoke-interface {v3, v4, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v7, v2, v3}, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->b(ILjava/lang/String;Z)Lcom/samsung/android/lib/episode/Scene$Builder;

    move-result-object v5

    goto :goto_8

    :sswitch_8
    const-string v3, "/Finder/Settings/SearchHistoryKeywords"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    goto :goto_8

    :cond_e
    if-eqz v4, :cond_13

    new-instance v3, Lcom/samsung/android/lib/episode/Scene$Builder;

    invoke-direct {v3, v2}, Lcom/samsung/android/lib/episode/Scene$Builder;-><init>(Ljava/lang/String;)V

    const-string v2, "pref_search_history"

    invoke-virtual {p0, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4, v2, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_10

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_f

    goto :goto_6

    :cond_f
    move v4, v0

    goto :goto_7

    :cond_10
    :goto_6
    move v4, v7

    :goto_7
    if-nez v4, :cond_11

    invoke-virtual {v3, v2, v7}, Lcom/samsung/android/lib/episode/Scene$Builder;->setValue(Ljava/lang/Object;Z)Lcom/samsung/android/lib/episode/Scene$Builder;

    :cond_11
    move-object v5, v3

    goto :goto_8

    :sswitch_9
    const-string v3, "/Finder/Settings/ShowDownloadsAndScreenshots"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    goto :goto_8

    :cond_12
    invoke-virtual {p0, v6, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "show_downloads_screenshots"

    invoke-interface {v3, v4, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v7, v2, v3}, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->b(ILjava/lang/String;Z)Lcom/samsung/android/lib/episode/Scene$Builder;

    move-result-object v5

    :cond_13
    :goto_8
    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lcom/samsung/android/lib/episode/Scene$Builder;->build()Lcom/samsung/android/lib/episode/Scene;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :cond_14
    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x70f88bce -> :sswitch_9
        -0x6ba2b73c -> :sswitch_8
        -0x61f0da28 -> :sswitch_7
        -0x47707955 -> :sswitch_6
        -0x276ba2de -> :sswitch_5
        -0x1531df2e -> :sswitch_4
        0xbc4dc3d -> :sswitch_3
        0x132f6ffd -> :sswitch_2
        0x3b882666 -> :sswitch_1
        0x6cde6b09 -> :sswitch_0
    .end sparse-switch
.end method

.method public final getVersion()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final isOpenable(Ljava/lang/String;)Lcom/samsung/android/lib/episode/SceneResult;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isOpenable() called : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->e:Ljava/lang/String;

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Lcom/samsung/android/lib/episode/SceneResult$Builder;

    invoke-direct {p0, p1}, Lcom/samsung/android/lib/episode/SceneResult$Builder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lcom/samsung/android/lib/episode/SceneResult$ResultType;->RESULT_FAIL:Lcom/samsung/android/lib/episode/SceneResult$ResultType;

    invoke-virtual {p0, p1}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setResult(Lcom/samsung/android/lib/episode/SceneResult$ResultType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    move-result-object p1

    sget-object v0, Lcom/samsung/android/lib/episode/SceneResult$ErrorType;->NOT_SUPPORTED:Lcom/samsung/android/lib/episode/SceneResult$ErrorType;

    invoke-virtual {p1, v0}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setErrorType(Lcom/samsung/android/lib/episode/SceneResult$ErrorType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    invoke-virtual {p0}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->build()Lcom/samsung/android/lib/episode/SceneResult;

    move-result-object p0

    const-string p1, "resultBuilder.build()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final isValid(Lcom/samsung/android/lib/episode/Scene;Lcom/samsung/android/lib/episode/Scene;)Z
    .locals 2

    :try_start_0
    const-string p0, "/Finder/Settings/ManageApps"

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/samsung/android/lib/episode/Scene;->getKey()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-static {p0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {p1}, Lcom/samsung/android/lib/episode/Scene;->getKey()Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/samsung/android/lib/episode/Scene;->getKey()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v0

    :goto_1
    invoke-static {p0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {p1}, Lcom/samsung/android/lib/episode/Scene;->getValue()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->a(Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object p0

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lcom/samsung/android/lib/episode/Scene;->getValue()Ljava/lang/String;

    move-result-object v0

    :cond_2
    invoke-static {v0}, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->a(Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_3
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/samsung/android/lib/episode/Scene;->getKey()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_4
    move-object p0, v0

    :goto_2
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lcom/samsung/android/lib/episode/Scene;->getKey()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_5
    move-object v1, v0

    :goto_3
    invoke-static {p0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/samsung/android/lib/episode/Scene;->getValue()Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_6
    move-object p0, v0

    :goto_4
    if-eqz p2, :cond_7

    invoke-virtual {p2}, Lcom/samsung/android/lib/episode/Scene;->getValue()Ljava/lang/String;

    move-result-object v0

    :cond_7
    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_5

    :catch_0
    :cond_8
    const/4 p0, 0x0

    :goto_5
    return p0
.end method

.method public final open(Ljava/lang/String;)V
    .locals 1

    const-string v0, "open() called : "

    invoke-static {v0, p1}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->e:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final setValues(Lcom/samsung/android/lib/episode/SourceInfo;Ljava/util/List;)Ljava/util/List;
    .locals 23

    invoke-virtual/range {p0 .. p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    const-class v2, Lg9/w;

    if-eqz v0, :cond_0

    invoke-static {v0, v2}, Ldagger/hilt/android/EntryPointAccessors;->fromApplication(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg9/w;

    check-cast v0, Lgl/t;

    invoke-virtual {v0}, Lgl/t;->m0()Lf9/t0;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    move-object v3, v1

    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "setValues() called : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", manager : "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, p0

    iget-object v5, v4, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->e:Ljava/lang/String;

    invoke-static {v5, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x1

    const/4 v6, 0x0

    if-eqz p2, :cond_2

    invoke-interface/range {p2 .. p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    xor-int/2addr v7, v3

    if-ne v7, v3, :cond_2

    move v7, v3

    goto :goto_2

    :cond_2
    move v7, v6

    :goto_2
    if-eqz v7, :cond_24

    invoke-virtual/range {p0 .. p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_24

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p2 .. p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_23

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/samsung/android/lib/episode/Scene;

    invoke-virtual {v9}, Lcom/samsung/android/lib/episode/Scene;->getKey()Ljava/lang/String;

    move-result-object v10

    const-string v11, "{\n                      \u2026                        }"

    if-eqz v10, :cond_22

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v12

    const-string v13, "context.getSharedPrefere\u2026)\n                .edit()"

    sparse-switch v12, :sswitch_data_0

    goto/16 :goto_14

    :sswitch_0
    const-string v12, "/Finder/Settings/ManageApps"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_3

    goto/16 :goto_14

    :cond_3
    invoke-virtual {v9}, Lcom/samsung/android/lib/episode/Scene;->getValue()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_6

    invoke-static {v9}, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider;->a(Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object v9

    if-eqz v9, :cond_6

    invoke-virtual {v9}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v12

    const-string v14, "pref_search_locations"

    invoke-virtual {v4, v14, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v14

    invoke-interface {v14}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v14

    invoke-static {v14, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_4
    :goto_4
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v9, v13}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Boolean;

    if-eqz v15, :cond_4

    invoke-virtual {v15}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    invoke-interface {v14, v13, v15}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_4

    :cond_5
    invoke-interface {v14}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_6
    invoke-static {v4, v2}, Ldagger/hilt/android/EntryPointAccessors;->fromApplication(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lg9/w;

    check-cast v9, Lgl/t;

    iget-object v9, v9, Lgl/t;->u0:Ljavax/inject/Provider;

    invoke-interface {v9}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lf9/p1;

    if-eqz v9, :cond_7

    invoke-virtual {v9}, Lf9/p1;->refreshEnabledSearchable()V

    :cond_7
    new-instance v9, Lcom/samsung/android/lib/episode/SceneResult$Builder;

    invoke-direct {v9, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;-><init>(Ljava/lang/String;)V

    sget-object v10, Lcom/samsung/android/lib/episode/SceneResult$ResultType;->RESULT_OK:Lcom/samsung/android/lib/episode/SceneResult$ResultType;

    invoke-virtual {v9, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setResult(Lcom/samsung/android/lib/episode/SceneResult$ResultType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    move-result-object v9

    invoke-static {v9, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_5
    move-object v3, v4

    goto/16 :goto_16

    :sswitch_1
    const-string v12, "/Finder/Settings/ShowSuggestedApps"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_22

    invoke-virtual {v9, v6}, Lcom/samsung/android/lib/episode/Scene;->getValueInt(I)I

    move-result v9

    if-eqz v9, :cond_8

    move v9, v3

    goto :goto_6

    :cond_8
    move v9, v6

    :goto_6
    if-eqz v0, :cond_9

    invoke-virtual {v0, v9}, Lf9/t0;->n(Z)V

    :cond_9
    new-instance v9, Lcom/samsung/android/lib/episode/SceneResult$Builder;

    invoke-direct {v9, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;-><init>(Ljava/lang/String;)V

    sget-object v10, Lcom/samsung/android/lib/episode/SceneResult$ResultType;->RESULT_OK:Lcom/samsung/android/lib/episode/SceneResult$ResultType;

    invoke-virtual {v9, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setResult(Lcom/samsung/android/lib/episode/SceneResult$ResultType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    move-result-object v9

    invoke-static {v9, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_5

    :sswitch_2
    const-string v12, "/Finder/Settings/ShowSearchHistory"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_a

    goto/16 :goto_14

    :cond_a
    invoke-virtual {v9, v6}, Lcom/samsung/android/lib/episode/Scene;->getValueInt(I)I

    move-result v9

    if-eqz v9, :cond_b

    move v9, v3

    goto :goto_7

    :cond_b
    move v9, v6

    :goto_7
    if-eqz v0, :cond_c

    invoke-virtual {v0, v9}, Lf9/t0;->k(Z)V

    :cond_c
    new-instance v9, Lcom/samsung/android/lib/episode/SceneResult$Builder;

    invoke-direct {v9, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;-><init>(Ljava/lang/String;)V

    sget-object v10, Lcom/samsung/android/lib/episode/SceneResult$ResultType;->RESULT_OK:Lcom/samsung/android/lib/episode/SceneResult$ResultType;

    invoke-virtual {v9, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setResult(Lcom/samsung/android/lib/episode/SceneResult$ResultType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    move-result-object v9

    invoke-static {v9, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_5

    :sswitch_3
    const-string v12, "/Finder/Settings/ShowSettingsSuggestions"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_d

    goto/16 :goto_14

    :cond_d
    invoke-virtual {v9, v6}, Lcom/samsung/android/lib/episode/Scene;->getValueInt(I)I

    move-result v9

    if-eqz v9, :cond_e

    move v9, v3

    goto :goto_8

    :cond_e
    move v9, v6

    :goto_8
    if-eqz v0, :cond_f

    invoke-virtual {v0, v9}, Lf9/t0;->m(Z)V

    :cond_f
    new-instance v9, Lcom/samsung/android/lib/episode/SceneResult$Builder;

    invoke-direct {v9, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;-><init>(Ljava/lang/String;)V

    sget-object v10, Lcom/samsung/android/lib/episode/SceneResult$ResultType;->RESULT_OK:Lcom/samsung/android/lib/episode/SceneResult$ResultType;

    invoke-virtual {v9, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setResult(Lcom/samsung/android/lib/episode/SceneResult$ResultType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    move-result-object v9

    invoke-static {v9, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_5

    :sswitch_4
    const-string v12, "/Finder/Settings/AppLaunchHistory"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_10

    goto/16 :goto_14

    :cond_10
    invoke-virtual {v9, v1, v3}, Lcom/samsung/android/lib/episode/Scene;->getValue(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v9

    new-instance v12, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider$setValues$1$1$sceneResultBuilder$typeToken$1;

    invoke-direct {v12}, Lcom/honeyspace/search/datamodel/provider/SearchBackupAndRestoreProvider$setValues$1$1$sceneResultBuilder$typeToken$1;-><init>()V

    invoke-virtual {v12}, Lcom/google/gson/reflect/TypeToken;->getType()Ljava/lang/reflect/Type;

    move-result-object v12

    new-instance v13, Lcom/google/gson/j;

    invoke-direct {v13}, Lcom/google/gson/j;-><init>()V

    invoke-static {v12}, Lcom/google/gson/reflect/TypeToken;->get(Ljava/lang/reflect/Type;)Lcom/google/gson/reflect/TypeToken;

    move-result-object v12

    if-nez v9, :cond_11

    move-object v9, v1

    goto :goto_9

    :cond_11
    new-instance v14, Ljava/io/StringReader;

    invoke-direct {v14, v9}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v14, v12}, Lcom/google/gson/j;->b(Ljava/io/Reader;Lcom/google/gson/reflect/TypeToken;)Ljava/lang/Object;

    move-result-object v9

    :goto_9
    check-cast v9, Ljava/util/HashMap;

    invoke-static {v4, v2}, Ldagger/hilt/android/EntryPointAccessors;->fromApplication(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lg9/w;

    check-cast v12, Lgl/t;

    iget-object v12, v12, Lgl/t;->m0:Ljavax/inject/Provider;

    invoke-interface {v12}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lf9/j;

    iget-object v13, v12, Lf9/j;->f:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    iget v14, v12, Lf9/j;->d:I

    if-lt v13, v14, :cond_12

    move v13, v3

    goto :goto_a

    :cond_12
    move v13, v6

    :goto_a
    if-nez v13, :cond_14

    const-string v13, "map"

    invoke-static {v9, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v9}, Ljava/util/Map;->isEmpty()Z

    move-result v13

    xor-int/2addr v13, v3

    if-eqz v13, :cond_14

    const-string v13, "pref_bnr_app_search_history"

    invoke-virtual {v4, v13, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v13

    invoke-interface {v13}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v13

    const-string v15, "context.getSharedPrefere\u2026VATE\n            ).edit()"

    invoke-static {v13, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v13}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_b
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_13

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/Map$Entry;

    invoke-interface {v15}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v1, v16

    check-cast v1, Ljava/lang/String;

    invoke-interface {v15}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    move-object/from16 p0, v4

    invoke-virtual {v15}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    invoke-interface {v13, v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-object/from16 v4, p0

    const/4 v1, 0x0

    const/4 v3, 0x1

    goto :goto_b

    :cond_13
    move-object/from16 p0, v4

    invoke-interface {v13}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v1, v12, Lf9/j;->c:Ljava/lang/String;

    invoke-virtual {v12, v1}, Lf9/j;->c(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-static {v3, v14}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v1, v6, v3}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v1

    iput-object v1, v12, Lf9/j;->g:Ljava/util/List;

    goto :goto_c

    :cond_14
    move-object/from16 p0, v4

    :goto_c
    new-instance v1, Lcom/samsung/android/lib/episode/SceneResult$Builder;

    invoke-direct {v1, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/samsung/android/lib/episode/SceneResult$ResultType;->RESULT_OK:Lcom/samsung/android/lib/episode/SceneResult$ResultType;

    invoke-virtual {v1, v3}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setResult(Lcom/samsung/android/lib/episode/SceneResult$ResultType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    move-result-object v1

    invoke-static {v1, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_10

    :sswitch_5
    move-object/from16 p0, v4

    const-string v1, "/Finder/Settings/ShowAppOptionsSearches"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    goto/16 :goto_11

    :cond_15
    invoke-virtual {v9, v6}, Lcom/samsung/android/lib/episode/Scene;->getValueInt(I)I

    move-result v1

    if-eqz v1, :cond_16

    const/4 v1, 0x1

    goto :goto_d

    :cond_16
    move v1, v6

    :goto_d
    if-eqz v0, :cond_17

    invoke-virtual {v0, v1}, Lf9/t0;->g(Z)V

    :cond_17
    new-instance v1, Lcom/samsung/android/lib/episode/SceneResult$Builder;

    invoke-direct {v1, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/samsung/android/lib/episode/SceneResult$ResultType;->RESULT_OK:Lcom/samsung/android/lib/episode/SceneResult$ResultType;

    invoke-virtual {v1, v3}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setResult(Lcom/samsung/android/lib/episode/SceneResult$ResultType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    move-result-object v1

    invoke-static {v1, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_10

    :sswitch_6
    move-object/from16 p0, v4

    const-string v1, "/Finder/Settings/ShowHiddenApps"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    goto :goto_11

    :cond_18
    invoke-virtual {v9, v6}, Lcom/samsung/android/lib/episode/Scene;->getValueInt(I)I

    move-result v1

    if-eqz v1, :cond_19

    const/4 v1, 0x1

    goto :goto_e

    :cond_19
    move v1, v6

    :goto_e
    if-eqz v0, :cond_1a

    invoke-virtual {v0, v1}, Lf9/t0;->i(Z)V

    :cond_1a
    new-instance v1, Lcom/samsung/android/lib/episode/SceneResult$Builder;

    invoke-direct {v1, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/samsung/android/lib/episode/SceneResult$ResultType;->RESULT_OK:Lcom/samsung/android/lib/episode/SceneResult$ResultType;

    invoke-virtual {v1, v3}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setResult(Lcom/samsung/android/lib/episode/SceneResult$ResultType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    move-result-object v1

    invoke-static {v1, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_10

    :sswitch_7
    move-object/from16 p0, v4

    const-string v1, "/Finder/Settings/ShowSearchSuggestions"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    goto :goto_11

    :cond_1b
    invoke-virtual {v9, v6}, Lcom/samsung/android/lib/episode/Scene;->getValueInt(I)I

    move-result v1

    if-eqz v1, :cond_1c

    const/4 v1, 0x1

    goto :goto_f

    :cond_1c
    move v1, v6

    :goto_f
    if-eqz v0, :cond_1d

    invoke-virtual {v0, v1}, Lf9/t0;->l(Z)V

    :cond_1d
    new-instance v1, Lcom/samsung/android/lib/episode/SceneResult$Builder;

    invoke-direct {v1, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/samsung/android/lib/episode/SceneResult$ResultType;->RESULT_OK:Lcom/samsung/android/lib/episode/SceneResult$ResultType;

    invoke-virtual {v1, v3}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setResult(Lcom/samsung/android/lib/episode/SceneResult$ResultType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    move-result-object v1

    invoke-static {v1, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_10
    move-object v9, v1

    move-object/from16 v3, p0

    goto/16 :goto_16

    :sswitch_8
    move-object/from16 p0, v4

    const-string v1, "/Finder/Settings/SearchHistoryKeywords"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    :goto_11
    move-object/from16 v3, p0

    goto/16 :goto_15

    :cond_1e
    const/4 v1, 0x1

    const/4 v3, 0x0

    invoke-virtual {v9, v3, v1}, Lcom/samsung/android/lib/episode/Scene;->getValue(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    const-string v1, "pref_search_history"

    move-object/from16 v3, p0

    invoke-virtual {v3, v1, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-static {v9, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v9, v1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {v3, v2}, Ldagger/hilt/android/EntryPointAccessors;->fromApplication(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg9/w;

    check-cast v1, Lgl/t;

    iget-object v1, v1, Lgl/t;->l0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf9/y;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    invoke-static {v4}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x0

    new-instance v4, Lf9/v;

    const/4 v9, 0x0

    invoke-direct {v4, v1, v9}, Lf9/v;-><init>(Lf9/y;Lkotlin/coroutines/Continuation;)V

    const/16 v21, 0x3

    const/16 v22, 0x0

    move-object/from16 v20, v4

    invoke-static/range {v17 .. v22}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v1, Lcom/samsung/android/lib/episode/SceneResult$Builder;

    invoke-direct {v1, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/samsung/android/lib/episode/SceneResult$ResultType;->RESULT_OK:Lcom/samsung/android/lib/episode/SceneResult$ResultType;

    invoke-virtual {v1, v4}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setResult(Lcom/samsung/android/lib/episode/SceneResult$ResultType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    move-result-object v1

    invoke-static {v1, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_12
    move-object v9, v1

    goto :goto_16

    :sswitch_9
    move-object v3, v4

    const-string v1, "/Finder/Settings/ShowDownloadsAndScreenshots"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f

    goto :goto_15

    :cond_1f
    invoke-virtual {v9, v6}, Lcom/samsung/android/lib/episode/Scene;->getValueInt(I)I

    move-result v1

    if-eqz v1, :cond_20

    const/4 v1, 0x1

    goto :goto_13

    :cond_20
    move v1, v6

    :goto_13
    if-eqz v0, :cond_21

    invoke-virtual {v0, v1}, Lf9/t0;->h(Z)V

    :cond_21
    new-instance v1, Lcom/samsung/android/lib/episode/SceneResult$Builder;

    invoke-direct {v1, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/samsung/android/lib/episode/SceneResult$ResultType;->RESULT_OK:Lcom/samsung/android/lib/episode/SceneResult$ResultType;

    invoke-virtual {v1, v4}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setResult(Lcom/samsung/android/lib/episode/SceneResult$ResultType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    move-result-object v1

    invoke-static {v1, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_12

    :cond_22
    :goto_14
    move-object v3, v4

    :goto_15
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "unknown key : "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Lcom/samsung/android/lib/episode/SceneResult$Builder;

    invoke-direct {v1, v10}, Lcom/samsung/android/lib/episode/SceneResult$Builder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/samsung/android/lib/episode/SceneResult$ResultType;->RESULT_FAIL:Lcom/samsung/android/lib/episode/SceneResult$ResultType;

    invoke-virtual {v1, v4}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setResult(Lcom/samsung/android/lib/episode/SceneResult$ResultType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    move-result-object v1

    sget-object v4, Lcom/samsung/android/lib/episode/SceneResult$ErrorType;->NOT_SUPPORTED:Lcom/samsung/android/lib/episode/SceneResult$ErrorType;

    invoke-virtual {v1, v4}, Lcom/samsung/android/lib/episode/SceneResult$Builder;->setErrorType(Lcom/samsung/android/lib/episode/SceneResult$ErrorType;)Lcom/samsung/android/lib/episode/SceneResult$Builder;

    move-result-object v9

    invoke-static {v9, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_16
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v7}, Ljava/util/Collection;->size()I

    move-result v4

    const/4 v10, 0x1

    add-int/2addr v4, v10

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v4, v3

    move v3, v10

    const/4 v1, 0x0

    goto/16 :goto_3

    :cond_23
    return-object v7

    :cond_24
    move-object v0, v1

    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x70f88bce -> :sswitch_9
        -0x6ba2b73c -> :sswitch_8
        -0x61f0da28 -> :sswitch_7
        -0x47707955 -> :sswitch_6
        -0x276ba2de -> :sswitch_5
        -0x1531df2e -> :sswitch_4
        0xbc4dc3d -> :sswitch_3
        0x132f6ffd -> :sswitch_2
        0x3b882666 -> :sswitch_1
        0x6cde6b09 -> :sswitch_0
    .end sparse-switch
.end method
