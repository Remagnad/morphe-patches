.class public final Lo9/q;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lf9/u0;

.field public final b:I

.field public final c:I

.field public final d:Ljava/util/Map;

.field public e:Ljava/util/Map;


# direct methods
.method public constructor <init>(Lf9/u0;)V
    .locals 9
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "runeStoneManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo9/q;->a:Lf9/u0;

    const/16 p1, 0x64

    iput p1, p0, Lo9/q;->b:I

    const/16 p1, 0xb

    iput p1, p0, Lo9/q;->c:I

    const/16 v0, 0x17

    new-array v0, v0, [Lmm/f;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lmm/f;

    const-string v4, "SUGGESTED_TIPCARD"

    invoke-direct {v3, v4, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x0

    aput-object v3, v0, v2

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lmm/f;

    const-string v5, "SUGGESTED_APPS"

    invoke-direct {v4, v5, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v4, v0, v1

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lmm/f;

    const-string v5, "HOT_WORDS"

    invoke-direct {v4, v5, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v4, v0, v2

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lmm/f;

    const-string v5, "SUGGESTED_TAG"

    invoke-direct {v4, v5, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v4, v0, v1

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lmm/f;

    const-string v5, "SUGGESTED_DIRECTORY"

    invoke-direct {v4, v5, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v4, v0, v2

    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lmm/f;

    const-string v5, "HISTORY_KEYWORD"

    invoke-direct {v4, v5, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v4, v0, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v3, Lmm/f;

    const-string v4, "AppTask"

    invoke-direct {v3, v4, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v3, v0, v2

    const/16 v1, 0xc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lmm/f;

    const-string v4, "PREDICT_CONTENTS"

    invoke-direct {v3, v4, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x7

    aput-object v3, v0, v2

    const/16 v2, 0xd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lmm/f;

    const-string v5, "PREDICT_KEYWORD"

    invoke-direct {v4, v5, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v3, 0x8

    aput-object v4, v0, v3

    const/16 v3, 0xe

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lmm/f;

    const-string v6, "com.android.settings.intelligence"

    invoke-direct {v5, v6, v4}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v4, 0x9

    aput-object v5, v0, v4

    const/16 v4, 0x14

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v6, Lmm/f;

    const-string v7, "com.android.systemui"

    invoke-direct {v6, v7, v5}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v5, 0xa

    aput-object v6, v0, v5

    const/16 v5, 0x15

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v7, Lmm/f;

    const-string v8, "PREDICT_APP_OPTIONS"

    invoke-direct {v7, v8, v6}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v7, v0, p1

    const/16 p1, 0x16

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v7, Lmm/f;

    const-string v8, "com.samsung.android.app.contacts"

    invoke-direct {v7, v8, v6}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v7, v0, v1

    const/16 v1, 0x65

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v6, Lmm/f;

    const-string v7, "com.samsung.android.app.routines"

    invoke-direct {v6, v7, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v6, v0, v2

    const/16 v1, 0x66

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v6, "com.samsung.android.bixby.agent"

    invoke-direct {v2, v6, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v2, v0, v3

    const/16 v1, 0x67

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "BRANCH"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0xf

    aput-object v2, v0, v1

    const/16 v1, 0x68

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x10

    aput-object v2, v0, v1

    const/16 v1, 0x69

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "com.android.vending/"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x11

    aput-object v2, v0, v1

    const/16 v1, 0xc7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "WEB_SEARCH_SUGGESTION"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x12

    aput-object v2, v0, v1

    const/16 v1, 0xc8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "com.samsung.android.app.galaxyfinder/moreoptions"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x13

    aput-object v2, v0, v1

    const/16 v1, 0xc9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "WEB_SEARCH"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v2, v0, v4

    const/16 v1, 0xca

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "SEARCH_MORE"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v2, v0, v5

    const/16 v1, 0xcb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "SEARCH_PROGRESS"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v2, v0, p1

    invoke-static {v0}, Lnm/u;->u0([Lmm/f;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lo9/q;->d:Ljava/util/Map;

    iput-object p1, p0, Lo9/q;->e:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)I
    .locals 1

    const-string v0, "informantKey"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lo9/q;->e:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    iget p0, p0, Lo9/q;->b:I

    :goto_0
    return p0
.end method

.method public final b(Ljava/lang/String;)V
    .locals 10

    const-string v0, "query"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lo9/q;->a:Lf9/u0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v0, Lf9/u0;->A:I

    iget v2, v0, Lf9/u0;->h:I

    if-ne v1, v2, :cond_0

    invoke-virtual {v0}, Lf9/u0;->c()V

    :cond_0
    iget v1, v0, Lf9/u0;->A:I

    iget v2, v0, Lf9/u0;->j:I

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    sget-object v2, Lnm/o;->e:Lnm/o;

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {}, Len/d;->a()J

    move-result-wide v4

    const-string v1, "getRecommendation:"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/searchrecommend/RunestoneSearchRecommendApi;

    iget-object v6, v0, Lf9/u0;->e:Landroid/content/Context;

    invoke-direct {v1, v6}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/searchrecommend/RunestoneSearchRecommendApi;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p1}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/searchrecommend/RunestoneSearchRecommendApi;->getRecommendedSFinderCategories(Ljava/lang/String;)Lcom/samsung/android/rubin/sdk/common/result/ApiResult;

    move-result-object p1

    instance-of v1, p1, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$SUCCESS;

    if-nez v1, :cond_3

    invoke-virtual {p1}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult;->getCode()Ljava/lang/Object;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "getRecommendation: failed "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    move-object p1, v2

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult;->toSuccess()Lcom/samsung/android/rubin/sdk/common/result/ApiResult$SUCCESS;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$SUCCESS;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/searchrecommend/model/SFinderCategory;

    invoke-virtual {p1}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/searchrecommend/model/SFinderCategory;->getCategories()Ljava/util/List;

    move-result-object p1

    invoke-static {v4, v5}, Len/e;->a(J)J

    move-result-wide v4

    invoke-static {v4, v5}, Len/a;->c(J)J

    move-result-wide v4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "getRecommendation: finished "

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "ms"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_2
    const-string v0, "AppTask"

    const-string v1, "com.android.settings.intelligence"

    const-string v4, "com.samsung.android.app.contacts"

    filled-new-array {v0, v1, v4}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    new-instance v6, Le0/g;

    const/4 v7, 0x7

    invoke-direct {v6, v7, p1}, Le0/g;-><init>(ILjava/lang/Object;)V

    invoke-static {v5, v6}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {p1, v6}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v8

    const v9, -0x1bc0cf42

    if-eq v8, v9, :cond_8

    const v9, -0x3d18aa0

    if-eq v8, v9, :cond_6

    const v9, 0x33e5c326

    if-eq v8, v9, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    goto :goto_4

    :cond_5
    const-string v7, "PREDICT_CONTENTS"

    filled-new-array {v0, v7}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    goto :goto_5

    :cond_6
    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    goto :goto_4

    :cond_7
    invoke-static {v4}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    goto :goto_5

    :cond_8
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9

    :goto_4
    move-object v7, v2

    goto :goto_5

    :cond_9
    const-string v7, "PREDICT_KEYWORD"

    filled-new-array {v7, v1}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    :goto_5
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_a
    invoke-static {v5}, Lcn/n;->v0(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object v0, p0, Lo9/q;->d:Ljava/util/Map;

    invoke-static {v0}, Lnm/u;->B0(Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {p1, v6}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v4, v3, 0x1

    if-ltz v3, :cond_b

    check-cast v2, Ljava/lang/String;

    iget v5, p0, Lo9/q;->c:I

    add-int/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lmm/n;->a:Lmm/n;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v3, v4

    goto :goto_6

    :cond_b
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :cond_c
    iput-object v0, p0, Lo9/q;->e:Ljava/util/Map;

    return-void
.end method
