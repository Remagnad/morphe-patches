.class public Lf9/p1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final PREF_SEARCH_LOCATIONS:Ljava/lang/String;

.field private final STORE_AUTHORITY_INDIA:Ljava/lang/String;

.field private final TAG:Ljava/lang/String;

.field private candidateSearchableList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Lf9/c1;",
            ">;"
        }
    .end annotation
.end field

.field private final configurationSource:Lh9/b;

.field private final context:Landroid/content/Context;

.field private enabledSearchable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

.field private final searchableUpdater:Lf9/q1;

.field private final validChecker:Lf9/b1;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lf9/q1;Lh9/b;)V
    .locals 10
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf9/p1;->context:Landroid/content/Context;

    iput-object p2, p0, Lf9/p1;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p3, p0, Lf9/p1;->searchableUpdater:Lf9/q1;

    iput-object p4, p0, Lf9/p1;->configurationSource:Lh9/b;

    const-string p2, "SearchableManager"

    iput-object p2, p0, Lf9/p1;->TAG:Ljava/lang/String;

    sget-object p3, Lnm/p;->e:Lnm/p;

    iput-object p3, p0, Lf9/p1;->candidateSearchableList:Ljava/util/Map;

    const-string p3, "pref_search_locations"

    iput-object p3, p0, Lf9/p1;->PREF_SEARCH_LOCATIONS:Ljava/lang/String;

    const-string p4, "com.samsung.android.lib.galaxyfinder.devicesearchindex.finderprovider"

    iput-object p4, p0, Lf9/p1;->STORE_AUTHORITY_INDIA:Ljava/lang/String;

    const-string p4, "init is called"

    invoke-static {p2, p4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p2

    invoke-virtual {p0, p2}, Lf9/p1;->initCandidateSearchableList(Lkotlinx/coroutines/CoroutineScope;)V

    const/4 p4, 0x0

    const/4 v6, 0x0

    new-instance v3, Lf9/f1;

    const/4 v7, 0x0

    invoke-direct {v3, p0, v7}, Lf9/f1;-><init>(Lf9/p1;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p2

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v3, Lf9/g1;

    invoke-direct {v3, p0, v7}, Lf9/g1;-><init>(Lf9/p1;Lkotlin/coroutines/Continuation;)V

    move-object v1, p4

    move-object v2, v6

    move v4, v8

    move-object v5, v9

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 p2, 0x0

    invoke-virtual {p1, p3, p2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type kotlin.collections.MutableMap<kotlin.String, kotlin.Boolean>"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Luh/a;->e(Ljava/util/Map;)Ljava/util/Map;

    iput-object p1, p0, Lf9/p1;->enabledSearchable:Ljava/util/Map;

    new-instance p1, Lf9/o1;

    invoke-direct {p1, p0}, Lf9/o1;-><init>(Lf9/p1;)V

    iput-object p1, p0, Lf9/p1;->validChecker:Lf9/b1;

    return-void
.end method

.method public static final access$addDynamicSearchable(Lf9/p1;Ljava/lang/String;)V
    .locals 7

    iget-object v0, p0, Lf9/p1;->context:Landroid/content/Context;

    const-string v1, "search"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.SearchManager"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/SearchManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/SearchManager;->semGetSearchablesInInsightSearch(Z)Ljava/util/List;

    move-result-object v0

    const-string v2, "sm.semGetSearchablesInInsightSearch(true)"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Landroid/app/SearchableInfo;

    invoke-virtual {v4}, Landroid/app/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_5

    invoke-virtual {v4}, Landroid/app/SearchableInfo;->getSuggestAuthority()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    move v5, v6

    goto :goto_2

    :cond_2
    :goto_1
    move v5, v1

    :goto_2
    if-nez v5, :cond_5

    invoke-virtual {v4}, Landroid/app/SearchableInfo;->getSuggestPackage()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_3

    goto :goto_3

    :cond_3
    move v5, v6

    goto :goto_4

    :cond_4
    :goto_3
    move v5, v1

    :goto_4
    if-nez v5, :cond_5

    invoke-virtual {v4}, Landroid/app/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lf9/p1;->b(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_5

    move v6, v1

    :cond_5
    if-eqz v6, :cond_0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/SearchableInfo;

    iget-object v2, p0, Lf9/p1;->candidateSearchableList:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {p0, p1}, Lf9/p1;->a(Ljava/lang/String;)V

    goto :goto_5

    :cond_7
    new-instance v2, Lf9/w0;

    invoke-virtual {v1}, Landroid/app/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "it.searchActivity.packageName"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lf9/w0;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1}, Landroid/app/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "it.searchActivity.className"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lf9/c1;->k(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Lf9/c1;->s(Landroid/app/SearchableInfo;)V

    sget-object v3, Lf9/y0;->t:Lf9/y0;

    invoke-virtual {v2, v3}, Lf9/c1;->n(Luh/a;)V

    iget-object v3, p0, Lf9/p1;->candidateSearchableList:Ljava/util/Map;

    new-instance v4, Lmm/f;

    invoke-direct {v4, p1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, v4}, Lnm/u;->w0(Ljava/util/Map;Lmm/f;)Ljava/util/Map;

    move-result-object v2

    iput-object v2, p0, Lf9/p1;->candidateSearchableList:Ljava/util/Map;

    iget-object v2, p0, Lf9/p1;->TAG:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/app/SearchableInfo;->getSuggestAuthority()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "addDynamicSearchable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    :cond_8
    return-void
.end method

.method public static final synthetic access$getConfigurationSource$p(Lf9/p1;)Lh9/b;
    .locals 0

    iget-object p0, p0, Lf9/p1;->configurationSource:Lh9/b;

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lf9/p1;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lf9/p1;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getEnabledSearchable$p(Lf9/p1;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lf9/p1;->enabledSearchable:Ljava/util/Map;

    return-object p0
.end method

.method public static final synthetic access$getHoneySystemSource$p(Lf9/p1;)Lcom/honeyspace/sdk/HoneySystemSource;
    .locals 0

    iget-object p0, p0, Lf9/p1;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    return-object p0
.end method

.method public static final synthetic access$getSTORE_AUTHORITY_INDIA$p(Lf9/p1;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lf9/p1;->STORE_AUTHORITY_INDIA:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getSearchableUpdater$p(Lf9/p1;)Lf9/q1;
    .locals 0

    iget-object p0, p0, Lf9/p1;->searchableUpdater:Lf9/q1;

    return-object p0
.end method

.method public static final synthetic access$invalidate(Lf9/p1;Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1}, Lf9/p1;->a(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$isBlockedPackage(Lf9/p1;Ljava/lang/String;)Z
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lf9/p1;->b(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final access$packageNameToInformantKey(Lf9/p1;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    sparse-switch p0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p0, "com.spotify.music"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "com.spotify.music/"

    goto :goto_0

    :sswitch_1
    const-string p0, "com.netflix.mediaclient"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move-object p1, p0

    goto :goto_0

    :sswitch_2
    const-string p0, "com.iloen.melon"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const-string p1, "com.iloen.melon/"

    goto :goto_0

    :sswitch_3
    const-string p0, "com.android.vending"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const-string p1, "com.android.vending/"

    goto :goto_0

    :sswitch_4
    const-string p0, "com.sec.android.app.samsungapps"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const-string p1, "com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity"

    goto :goto_0

    :sswitch_5
    const-string p0, "com.google.android.youtube"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const-string p1, "com.google.android.youtube/"

    :goto_0
    return-object p1

    :sswitch_data_0
    .sparse-switch
        -0x7bb8dc04 -> :sswitch_5
        -0x490565ea -> :sswitch_4
        -0x3e676dcf -> :sswitch_3
        0x14a1cfed -> :sswitch_2
        0x1dd9a466 -> :sswitch_1
        0x248cd444 -> :sswitch_0
    .end sparse-switch
.end method

.method public static final access$removeDynamicSearchable(Lf9/p1;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lf9/p1;->candidateSearchableList:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf9/c1;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lf9/c1;->m:Luh/a;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lf9/y0;->t:Lf9/y0;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lf9/p1;->candidateSearchableList:Ljava/util/Map;

    const-string v1, "<this>"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lnm/u;->B0(Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    if-eqz v1, :cond_2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v0}, Lzn/a;->p0(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    goto :goto_1

    :cond_2
    sget-object v0, Lnm/p;->e:Lnm/p;

    :goto_1
    iput-object v0, p0, Lf9/p1;->candidateSearchableList:Ljava/util/Map;

    iget-object p0, p0, Lf9/p1;->TAG:Ljava/lang/String;

    const-string v0, "removeDynamicSearchable: "

    invoke-static {v0, p1, p0}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public static b(Ljava/lang/String;)Z
    .locals 5

    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Y29tLmdvb2dsZS5hbmRyb2lkLmFwcHMuYm9va3M="

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "Y29tLmFuZHJvaWQuY2hyb21l"

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "Y29tLmdvb2dsZS5hbmRyb2lkLmFwcHMuZG9jcw=="

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "Y29tLmdvb2dsZS5hbmRyb2lkLnZpZGVvcw=="

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x3

    aput-object v1, v0, v4

    const-string v1, "LmFtYXpvbi4="

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x4

    aput-object v1, v0, v4

    const-string v1, "Y29tLmltZGIubW9iaWxl"

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x5

    aput-object v1, v0, v4

    const-string v1, "LmViYXku"

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x6

    aput-object v1, v0, v4

    const-string v1, "Y29tLnR3aXR0ZXIuYW5kcm9pZA=="

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x7

    aput-object v1, v0, v4

    const-string v1, "Y29tLnBheXBhbC5hbmRyb2lkLnAycG1vYmlsZQ=="

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x8

    aput-object v1, v0, v4

    const-string v1, "Y29tLnRyaXBhZHZpc29yLnRyaXBhZHZpc29y"

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x9

    aput-object v1, v0, v4

    const-string v1, "Y29tLmJhaWR1LnNlYXJjaGJveF9zYW1zdW5n"

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xa

    aput-object v1, v0, v4

    const-string v1, "Y29tLmJhaWR1LnNlYXJjaGJveA=="

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xb

    aput-object v1, v0, v4

    const-string v1, "Y29tLmJhaWR1Lm5ldGRpc2tfc3M="

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xc

    aput-object v1, v0, v4

    const-string v1, "Y29tLmFuZHJvaWQuY29udGFjdHM"

    invoke-static {v1}, Lxn/s;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xd

    aput-object v1, v0, v4

    invoke-static {v0}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v2, v3

    :cond_2
    :goto_0
    return v2
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lf9/p1;->TAG:Ljava/lang/String;

    const-string v1, "invalidate: "

    invoke-static {v1, p1, v0}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Lf9/p1;->candidateSearchableList:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lf9/c1;

    if-eqz p0, :cond_0

    iget p1, p0, Lf9/c1;->b:I

    iput p1, p0, Lf9/c1;->l:I

    :cond_0
    return-void
.end method

.method public getActiveSearchableFor(Ljava/lang/String;)Lf9/c1;
    .locals 2

    const-string v0, "informantKey"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lf9/p1;->candidateSearchableList:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lf9/c1;

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    iget-object v1, p0, Lf9/p1;->validChecker:Lf9/b1;

    invoke-virtual {p1, v1}, Lf9/c1;->i(Lf9/b1;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    iget-object p0, p0, Lf9/p1;->enabledSearchable:Ljava/util/Map;

    iget-object v1, p1, Lf9/c1;->a:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_0

    :cond_1
    iget-boolean p0, p1, Lf9/c1;->j:Z

    :goto_0
    if-nez p0, :cond_3

    return-object v0

    :cond_2
    move-object p1, v0

    :cond_3
    return-object p1
.end method

.method public final getActiveSearchableList()Lkotlinx/coroutines/flow/Flow;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lf9/c1;",
            ">;>;"
        }
    .end annotation

    new-instance v0, Lf9/m1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lf9/m1;-><init>(Lf9/p1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    return-object p0
.end method

.method public getCandidateSearchable()Ljava/util/Map;
    .locals 17

    move-object/from16 v0, p0

    new-instance v1, Lkotlin/jvm/internal/z;

    invoke-direct {v1}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-static {}, Lzl/b;->P()J

    move-result-wide v2

    const/16 v4, 0xb

    new-array v4, v4, [Lf9/c1;

    new-instance v5, Lf9/w0;

    const-string v6, "com.samsung.android.app.tips"

    invoke-direct {v5, v6}, Lf9/w0;-><init>(Ljava/lang/String;)V

    const-string v7, "Tips"

    invoke-virtual {v5, v7}, Lf9/c1;->j(Ljava/lang/String;)V

    sget-object v7, Lf9/a1;->t:Lf9/a1;

    invoke-virtual {v5, v7}, Lf9/c1;->n(Luh/a;)V

    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8}, Landroid/content/Intent;-><init>()V

    const-string v9, "com.samsung.android.app.tips/.search.TipsSearchActivity"

    invoke-static {v9}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {v5, v8}, Lf9/c1;->r(Landroid/content/Intent;)V

    new-instance v8, Landroid/content/ComponentName;

    const-string v9, "com.samsung.android.app.tips.TipsMainActivity"

    invoke-direct {v8, v6, v9}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    const/4 v6, 0x0

    aput-object v5, v4, v6

    new-instance v5, Lf9/w0;

    const-string v8, "com.sec.android.app.launcher"

    invoke-direct {v5, v8}, Lf9/w0;-><init>(Ljava/lang/String;)V

    const-string v8, "com.honeyspace.ui.common.widget.WidgetSearchProvider"

    invoke-virtual {v5, v8}, Lf9/c1;->j(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lf9/c1;->n(Luh/a;)V

    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8}, Landroid/content/Intent;-><init>()V

    const-string v9, "com.sec.android.app.launcher/com.android.launcher3.uioverrides.QuickstepLauncher"

    invoke-static {v9}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {v5, v8}, Lf9/c1;->r(Landroid/content/Intent;)V

    const/4 v8, 0x1

    aput-object v5, v4, v8

    new-instance v5, Lf9/w0;

    const-string v9, "com.samsung.android.app.routines"

    invoke-direct {v5, v9}, Lf9/w0;-><init>(Ljava/lang/String;)V

    const-string v10, "com.samsung.android.app.routines.RoutineSearchProvider"

    invoke-virtual {v5, v10}, Lf9/c1;->j(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lf9/c1;->n(Luh/a;)V

    new-instance v10, Landroid/content/Intent;

    const-string v11, "com.samsung.android.app.routines.NAVI_LAUNCH_FOR_SEARCH"

    invoke-direct {v10, v11}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v11, "com.samsung.android.app.routines/.ui.main.search.RoutineMainSearchActivity"

    invoke-static {v11}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {v5, v10}, Lf9/c1;->r(Landroid/content/Intent;)V

    new-instance v10, Landroid/content/ComponentName;

    const-string v11, "com.samsung.android.app.routines.ui.main.RoutineLaunchActivityDummy"

    invoke-direct {v10, v9, v11}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v10}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    const/4 v9, 0x2

    aput-object v5, v4, v9

    new-instance v5, Lf9/w0;

    const-string v10, "com.android.systemui"

    invoke-direct {v5, v10}, Lf9/w0;-><init>(Ljava/lang/String;)V

    const-string v10, "com.android.systemui.indexsearch.DetailPanelLaunchActivity"

    invoke-virtual {v5, v10}, Lf9/c1;->k(Ljava/lang/String;)V

    const-string v10, "com.android.systemui.indexsearch.provider"

    invoke-virtual {v5, v10}, Lf9/c1;->j(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lf9/c1;->n(Luh/a;)V

    new-instance v10, Landroid/content/Intent;

    const-string v11, "com.android.systemui.indexsearch.OPEN_DETAIL"

    invoke-direct {v10, v11}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v11, "com.android.systemui/.indexsearch.DetailPanelLaunchActivity"

    invoke-static {v11}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {v5, v10}, Lf9/c1;->p(Landroid/content/Intent;)V

    const/4 v10, 0x3

    aput-object v5, v4, v10

    new-instance v5, Lf9/w0;

    const-string v10, "com.sec.android.app.samsungapps"

    invoke-direct {v5, v10}, Lf9/w0;-><init>(Ljava/lang/String;)V

    iget-object v11, v0, Lf9/p1;->STORE_AUTHORITY_INDIA:Ljava/lang/String;

    invoke-virtual {v5, v11}, Lf9/c1;->j(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lf9/c1;->n(Luh/a;)V

    new-instance v11, Landroid/content/ComponentName;

    const-string v12, "com.sec.android.app.samsungapps.SamsungAppsMainActivity"

    invoke-direct {v11, v10, v12}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v11}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    const/4 v11, 0x4

    aput-object v5, v4, v11

    new-instance v5, Lf9/w0;

    const-string v11, "com.samsung.android.voc"

    invoke-direct {v5, v11}, Lf9/w0;-><init>(Ljava/lang/String;)V

    const-string v13, "com.samsung.android.voc.sfinder.indexing.provider"

    invoke-virtual {v5, v13}, Lf9/c1;->j(Ljava/lang/String;)V

    sget-object v13, Lf9/z0;->t:Lf9/z0;

    invoke-virtual {v5, v13}, Lf9/c1;->n(Luh/a;)V

    new-instance v14, Landroid/content/Intent;

    const-string v15, "com.samsung.android.intent.action.DEVICE_SEARCH"

    invoke-direct {v14, v15}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v15, "com.samsung.android.voc/.LauncherActivity"

    invoke-static {v15}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {v5, v14}, Lf9/c1;->r(Landroid/content/Intent;)V

    new-instance v14, Landroid/content/ComponentName;

    const-string v15, "com.samsung.android.voc.LauncherActivity"

    invoke-direct {v14, v11, v15}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v14}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    const/4 v11, 0x5

    aput-object v5, v4, v11

    new-instance v5, Lf9/w0;

    const-string v11, "com.sec.android.app.myfiles"

    invoke-direct {v5, v11}, Lf9/w0;-><init>(Ljava/lang/String;)V

    const-string v14, "com.sec.android.app.myfiles.deviceSearch.DeviceSearchIndexProvider"

    invoke-virtual {v5, v14}, Lf9/c1;->j(Ljava/lang/String;)V

    invoke-virtual {v5, v13}, Lf9/c1;->n(Luh/a;)V

    new-instance v14, Landroid/content/Intent;

    const-string v15, "com.sec.android.app.myfiles.FINDER_SEARCH_IN_APP"

    invoke-direct {v14, v15}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v15, "com.sec.android.app.myfiles/.ui.MainActivity"

    invoke-static {v15}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {v5, v14}, Lf9/c1;->r(Landroid/content/Intent;)V

    new-instance v14, Landroid/content/ComponentName;

    const-string v15, "com.sec.android.app.myfiles.ui.MainActivity"

    invoke-direct {v14, v11, v15}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v14}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    const/4 v11, 0x6

    aput-object v5, v4, v11

    new-instance v5, Lf9/w0;

    const-string v11, "com.samsung.android.email.provider"

    invoke-direct {v5, v11}, Lf9/w0;-><init>(Ljava/lang/String;)V

    const-string v14, "com.samsung.android.email.provider.devicesearch.DeviceSearchIndexProvider"

    invoke-virtual {v5, v14}, Lf9/c1;->j(Ljava/lang/String;)V

    invoke-virtual {v5, v13}, Lf9/c1;->n(Luh/a;)V

    new-instance v14, Landroid/content/Intent;

    const-string v15, "android.intent.action.SEARCH"

    invoke-direct {v14, v15}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v16, "com.samsung.android.email.provider/com.samsung.android.email.ui.activity.SearchActivity"

    invoke-static/range {v16 .. v16}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v9

    invoke-virtual {v14, v9}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {v5, v14}, Lf9/c1;->r(Landroid/content/Intent;)V

    new-instance v9, Landroid/content/ComponentName;

    const-string v14, "com.samsung.android.email.ui.activity.SearchActivity"

    invoke-direct {v9, v11, v14}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v9}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    const/4 v9, 0x7

    aput-object v5, v4, v9

    new-instance v5, Lf9/w0;

    const-string v9, "com.samsung.android.messaging"

    invoke-direct {v5, v9}, Lf9/w0;-><init>(Ljava/lang/String;)V

    const-string v11, "com.samsung.android.messaging.ui.DeviceSearchProvider"

    invoke-virtual {v5, v11}, Lf9/c1;->j(Ljava/lang/String;)V

    invoke-virtual {v5, v13}, Lf9/c1;->n(Luh/a;)V

    new-instance v11, Landroid/content/Intent;

    invoke-direct {v11}, Landroid/content/Intent;-><init>()V

    const-string v14, "com.samsung.android.messaging/.ui.view.search.SearchActivity"

    invoke-static {v14}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v14

    invoke-virtual {v11, v14}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {v5, v11}, Lf9/c1;->r(Landroid/content/Intent;)V

    new-instance v11, Landroid/content/ComponentName;

    const-string v14, "com.android.mms.ui.ConversationComposer"

    invoke-direct {v11, v9, v14}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v11}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    const/16 v9, 0x8

    aput-object v5, v4, v9

    new-instance v5, Lf9/w0;

    const-string v9, "com.samsung.android.app.contacts"

    invoke-direct {v5, v9}, Lf9/w0;-><init>(Ljava/lang/String;)V

    const-string v11, "com.samsung.android.devicesearch.contacts"

    invoke-virtual {v5, v11}, Lf9/c1;->j(Ljava/lang/String;)V

    invoke-virtual {v5, v13}, Lf9/c1;->n(Luh/a;)V

    new-instance v11, Landroid/content/Intent;

    invoke-direct {v11, v15}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v14, "com.samsung.android.app.contacts/com.samsung.android.contacts.search.activity.ContactSearchActivity"

    invoke-static {v14}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v14

    invoke-virtual {v11, v14}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {v5, v11}, Lf9/c1;->r(Landroid/content/Intent;)V

    new-instance v11, Landroid/content/ComponentName;

    const-string v14, "com.samsung.android.contacts.contactslist.PeopleActivity"

    invoke-direct {v11, v9, v14}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v11}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    const/16 v9, 0x9

    aput-object v5, v4, v9

    new-instance v5, Lf9/w0;

    const-string v9, "com.android.settings.intelligence"

    invoke-direct {v5, v9}, Lf9/w0;-><init>(Ljava/lang/String;)V

    const-string v9, "com.samsung.android.settings.intelligence.search.devicesearch.DeviceSearchIndexProvider"

    invoke-virtual {v5, v9}, Lf9/c1;->j(Ljava/lang/String;)V

    invoke-virtual {v5, v13}, Lf9/c1;->n(Luh/a;)V

    new-instance v9, Landroid/content/Intent;

    const-string v11, "com.samsung.android.action.DEVICE_SEARCH_TRAMPOLINE"

    invoke-direct {v9, v11}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v11, "com.android.settings/com.samsung.android.settings.search.devicesearch.DeviceSearchTrampoline"

    invoke-static {v11}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {v5, v9}, Lf9/c1;->r(Landroid/content/Intent;)V

    new-instance v9, Landroid/content/ComponentName;

    const-string v11, "com.android.settings"

    const-string v13, "com.android.settings.Settings"

    invoke-direct {v9, v11, v13}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v9}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    const/16 v9, 0xa

    aput-object v5, v4, v9

    invoke-static {v4}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static {}, Lf9/o;->a()Z

    move-result v5

    if-eqz v5, :cond_1

    sget-boolean v5, Le9/c;->a:Z

    invoke-static {}, Loc/a;->v()Z

    move-result v5

    if-eqz v5, :cond_0

    new-instance v5, Lf9/w0;

    const-string v11, "WEB_SEARCH"

    invoke-direct {v5, v11, v6}, Lf9/w0;-><init>(Ljava/lang/String;I)V

    iget-object v11, v0, Lf9/p1;->context:Landroid/content/Context;

    invoke-static {v11}, Loc/a;->w(Landroid/content/Context;)Z

    move-result v11

    invoke-virtual {v5, v11}, Lf9/c1;->m(Z)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    new-instance v5, Lf9/w0;

    const-string v11, "com.samsung.android.app.searchwidget"

    invoke-direct {v5, v11}, Lf9/w0;-><init>(Ljava/lang/String;)V

    const-string v11, "com.samsung.android.app.searchwidget.devicesearchindex.finderprovider"

    invoke-virtual {v5, v11}, Lf9/c1;->j(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lf9/c1;->n(Luh/a;)V

    const-string v7, "com.samsung.android.app.searchwidget/.uimodule.searchable.DeviceSearchProvider"

    invoke-static {v7}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance v5, Lf9/w0;

    const-string v7, "com.android.vending/"

    invoke-direct {v5, v7, v8}, Lf9/w0;-><init>(Ljava/lang/String;I)V

    invoke-static {}, Lxn/s;->C()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lf9/c1;->q(Ljava/lang/String;)V

    new-instance v7, Landroid/content/ComponentName;

    const-string v11, "com.android.vending"

    const-string v13, "com.android.vending.AssetBrowserActivity"

    invoke-direct {v7, v11, v13}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    new-instance v5, Lf9/k2;

    iget-object v7, v0, Lf9/p1;->context:Landroid/content/Context;

    invoke-direct {v5, v7}, Lf9/k2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5}, Lf9/k2;->a()Z

    move-result v5

    if-eqz v5, :cond_2

    new-instance v5, Lf9/w0;

    const-string v7, "BRANCH"

    invoke-direct {v5, v7, v6}, Lf9/w0;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v5, v6}, Lf9/c1;->m(Z)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    new-instance v5, Lf9/w0;

    const-string v7, "com.netflix.mediaclient"

    invoke-direct {v5, v7, v8}, Lf9/w0;-><init>(Ljava/lang/String;I)V

    invoke-static {}, Lxn/s;->E()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Lf9/c1;->q(Ljava/lang/String;)V

    new-instance v11, Landroid/content/ComponentName;

    const-string v13, "com.netflix.mediaclient.ui.launch.UIWebViewActivity"

    invoke-direct {v11, v7, v13}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v11}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v5, Lf9/w0;

    const-string v7, "com.spotify.music/"

    invoke-direct {v5, v7, v8}, Lf9/w0;-><init>(Ljava/lang/String;I)V

    invoke-static {}, Lxn/s;->J()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lf9/c1;->q(Ljava/lang/String;)V

    new-instance v7, Landroid/content/ComponentName;

    const-string v11, "com.spotify.music"

    const-string v13, "com.spotify.music.MainActivity"

    invoke-direct {v7, v11, v13}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v5, Lf9/w0;

    const-string v7, "com.iloen.melon/"

    invoke-direct {v5, v7, v8}, Lf9/w0;-><init>(Ljava/lang/String;I)V

    invoke-static {}, Lxn/s;->D()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lf9/c1;->q(Ljava/lang/String;)V

    new-instance v7, Landroid/content/ComponentName;

    const-string v11, "com.iloen.melon"

    const-string v13, "com.iloen.melon.MusicBrowserActivity"

    invoke-direct {v7, v11, v13}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v5, Lf9/w0;

    const-string v7, "com.google.android.youtube/"

    invoke-direct {v5, v7, v8}, Lf9/w0;-><init>(Ljava/lang/String;I)V

    invoke-static {}, Lxn/s;->L()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lf9/c1;->q(Ljava/lang/String;)V

    new-instance v7, Landroid/content/ComponentName;

    const-string v11, "com.google.android.youtube"

    const-string v13, "com.google.android.youtube.app.honeycomb.Shell$HomeActivity"

    invoke-direct {v7, v11, v13}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v5, Lf9/w0;

    const-string v7, "com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity"

    invoke-direct {v5, v7, v8}, Lf9/w0;-><init>(Ljava/lang/String;I)V

    invoke-static {}, Lxn/s;->B()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lf9/c1;->q(Ljava/lang/String;)V

    new-instance v7, Landroid/content/ComponentName;

    invoke-direct {v7, v10, v12}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v5, v0, Lf9/p1;->context:Landroid/content/Context;

    const-string v7, "search"

    invoke-virtual {v5, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    const-string v7, "null cannot be cast to non-null type android.app.SearchManager"

    invoke-static {v5, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroid/app/SearchManager;

    invoke-static {v4, v9}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-static {v7}, Lzn/a;->Q(I)I

    move-result v7

    invoke-static {v7}, Lk9/c;->m(I)I

    move-result v7

    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10, v7}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Lf9/c1;

    invoke-virtual {v12}, Lf9/c1;->e()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v10, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    invoke-virtual {v10}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-virtual {v5, v8}, Landroid/app/SearchManager;->semGetSearchablesInInsightSearch(Z)Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_e

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Landroid/app/SearchableInfo;

    invoke-virtual {v12}, Landroid/app/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object v13

    if-eqz v13, :cond_5

    invoke-virtual {v13}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v13

    goto :goto_3

    :cond_5
    const/4 v13, 0x0

    :goto_3
    if-eqz v13, :cond_7

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_6

    goto :goto_4

    :cond_6
    move v13, v6

    goto :goto_5

    :cond_7
    :goto_4
    move v13, v8

    :goto_5
    if-nez v13, :cond_c

    invoke-virtual {v12}, Landroid/app/SearchableInfo;->getSuggestAuthority()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_9

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_8

    goto :goto_6

    :cond_8
    move v13, v6

    goto :goto_7

    :cond_9
    :goto_6
    move v13, v8

    :goto_7
    if-nez v13, :cond_c

    invoke-virtual {v12}, Landroid/app/SearchableInfo;->getSuggestPackage()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_b

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_a

    goto :goto_8

    :cond_a
    move v13, v6

    goto :goto_9

    :cond_b
    :goto_8
    move v13, v8

    :goto_9
    if-nez v13, :cond_c

    invoke-virtual {v12}, Landroid/app/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lf9/p1;->b(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_c

    invoke-virtual {v12}, Landroid/app/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v7, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_c

    move v12, v8

    goto :goto_a

    :cond_c
    move v12, v6

    :goto_a
    if-eqz v12, :cond_4

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_d
    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/SearchableInfo;

    new-instance v7, Lf9/w0;

    invoke-virtual {v6}, Landroid/app/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const-string v10, "it.searchActivity.packageName"

    invoke-static {v8, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v10, 0x2

    invoke-direct {v7, v8, v10}, Lf9/w0;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v6}, Landroid/app/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v8

    const-string v11, "it.searchActivity.className"

    invoke-static {v8, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Lf9/c1;->k(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Lf9/c1;->s(Landroid/app/SearchableInfo;)V

    sget-object v6, Lf9/y0;->t:Lf9/y0;

    invoke-virtual {v7, v6}, Lf9/c1;->n(Luh/a;)V

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_e
    iput-object v4, v1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-instance v4, Len/f;

    invoke-static {v2, v3}, Len/e;->a(J)J

    move-result-wide v2

    invoke-direct {v4, v2, v3}, Len/f;-><init>(J)V

    iget-object v0, v0, Lf9/p1;->TAG:Ljava/lang/String;

    invoke-virtual {v4}, Len/f;->a()J

    move-result-wide v2

    invoke-static {v2, v3}, Len/a;->f(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getCandidateSearchable: takes "

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, v1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0, v9}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-static {v1}, Lzn/a;->Q(I)I

    move-result v1

    invoke-static {v1}, Lk9/c;->m(I)I

    move-result v1

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lf9/c1;

    invoke-virtual {v3}, Lf9/c1;->e()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    :cond_f
    return-object v2
.end method

.method public final getCandidateSearchableKeys()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lf9/p1;->candidateSearchableList:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public final getCandidateSearchableList()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lf9/c1;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lf9/p1;->candidateSearchableList:Ljava/util/Map;

    return-object p0
.end method

.method public final getTAG()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lf9/p1;->TAG:Ljava/lang/String;

    return-object p0
.end method

.method public final getValidChecker()Lf9/b1;
    .locals 0

    iget-object p0, p0, Lf9/p1;->validChecker:Lf9/b1;

    return-object p0
.end method

.method public initCandidateSearchableList(Lkotlinx/coroutines/CoroutineScope;)V
    .locals 6

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lf9/n1;

    const/4 v0, 0x0

    invoke-direct {v3, p0, v0}, Lf9/n1;-><init>(Lf9/p1;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public final initSearchableState()V
    .locals 3

    iget-object v0, p0, Lf9/p1;->context:Landroid/content/Context;

    iget-object v1, p0, Lf9/p1;->PREF_SEARCH_LOCATIONS:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lf9/p1;->enabledSearchable:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sget-boolean v0, Le9/c;->a:Z

    sget-boolean v0, Le9/c;->d:Z

    if-eqz v0, :cond_0

    const-string v0, "WEB_SEARCH"

    invoke-virtual {p0, v0, v2}, Lf9/p1;->setSearchableEnable(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public final isAllItemsEnabled()Z
    .locals 4

    iget-object p0, p0, Lf9/p1;->enabledSearchable:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "BRANCH"

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_3

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v3

    goto :goto_1

    :cond_3
    :goto_0
    move v0, v1

    :goto_1
    if-nez v0, :cond_1

    move v1, v3

    :cond_4
    :goto_2
    return v1
.end method

.method public final isBranchEnable()Z
    .locals 1

    iget-object p0, p0, Lf9/p1;->enabledSearchable:Ljava/util/Map;

    const-string v0, "BRANCH"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isEnabled(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "informantKey"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lf9/p1;->getActiveSearchableFor(Ljava/lang/String;)Lf9/c1;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final refreshEnabledSearchable()V
    .locals 3

    iget-object v0, p0, Lf9/p1;->enabledSearchable:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lf9/p1;->context:Landroid/content/Context;

    iget-object v1, p0, Lf9/p1;->PREF_SEARCH_LOCATIONS:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlin.collections.MutableMap<kotlin.String, kotlin.Boolean>"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Luh/a;->e(Ljava/util/Map;)Ljava/util/Map;

    iput-object v0, p0, Lf9/p1;->enabledSearchable:Ljava/util/Map;

    return-void
.end method

.method public final setCandidateSearchableList(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Lf9/c1;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lf9/p1;->candidateSearchableList:Ljava/util/Map;

    return-void
.end method

.method public final setSearchableEnable(Ljava/lang/String;Z)V
    .locals 1

    const-string v0, "informantKey"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    iget-object p0, p0, Lf9/p1;->enabledSearchable:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
