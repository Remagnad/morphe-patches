.class public final Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;
.super Landroid/content/ContentProvider;
.source "SourceFile"


# static fields
.field public static final synthetic j:I


# instance fields
.field public final e:Lmm/j;

.field public final h:Lmm/j;

.field public final i:Lmm/j;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    new-instance v0, Lbi/c;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lbi/c;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;->e:Lmm/j;

    new-instance v0, Lbi/c;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lbi/c;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;->h:Lmm/j;

    new-instance v0, Lbi/c;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lbi/c;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;->i:Lmm/j;

    return-void
.end method

.method public static final a(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lbi/d;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lbi/d;

    iget v1, v0, Lbi/d;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lbi/d;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lbi/d;

    invoke-direct {v0, p0, p1}, Lbi/d;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lbi/d;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lbi/d;->k:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lbi/d;->h:Lti/w;

    iget-object v2, v0, Lbi/d;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p1, p0

    move-object p0, v2

    goto :goto_1

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;->h:Lmm/j;

    invoke-virtual {p1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lti/w;

    if-eqz p1, :cond_5

    iput-object p0, v0, Lbi/d;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;

    iput-object p1, v0, Lbi/d;->h:Lti/w;

    iput v4, v0, Lbi/d;->k:I

    invoke-virtual {p1, v0}, Lti/w;->g(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    goto :goto_3

    :cond_4
    :goto_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;->i:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lti/e0;

    if-eqz p0, :cond_5

    const/4 v2, 0x0

    iput-object v2, v0, Lbi/d;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;

    iput-object v2, v0, Lbi/d;->h:Lti/w;

    iput v3, v0, Lbi/d;->k:I

    invoke-virtual {p0, p1, v0}, Lti/e0;->a(Lti/w;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_5

    goto :goto_3

    :cond_5
    :goto_2
    sget-object v1, Lmm/n;->a:Lmm/n;

    :goto_3
    return-object v1
.end method


# virtual methods
.method public final call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 11

    const-string p3, "method"

    invoke-static {p1, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p3

    const/4 v0, 0x1

    const/4 v1, 0x0

    sparse-switch p3, :sswitch_data_0

    goto/16 :goto_7

    :sswitch_0
    const-string p2, "openPanel"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_11

    new-instance p1, Lgi/b;

    invoke-direct {p1}, Lgi/b;-><init>()V

    invoke-static {p0}, Lgi/b;->b(Landroid/content/Context;)V

    goto/16 :goto_7

    :sswitch_1
    const-string p2, "clearAppsEdge"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_7

    :cond_1
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lbi/b;

    invoke-direct {v5, p0, v1}, Lbi/b;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto/16 :goto_7

    :sswitch_2
    const-string p2, "getAppsInfo"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_7

    :cond_2
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lti/w;

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Lti/w;->j()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lui/i;

    iget v2, p3, Lui/i;->c:I

    if-eqz v2, :cond_8

    const/4 v3, 0x4

    if-eq v2, v3, :cond_4

    goto :goto_0

    :cond_4
    iget-object p3, p3, Lui/i;->j:Ljava/lang/String;

    if-eqz p3, :cond_5

    const-string v2, ";"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p3, v2}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p3

    invoke-static {p3}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p3

    goto :goto_1

    :cond_5
    move-object p3, v1

    :goto_1
    if-eqz p3, :cond_3

    sget-object v2, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->COMPONENT1:Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v2

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v3

    :goto_2
    if-ge v2, v3, :cond_3

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_6

    move v4, v0

    goto :goto_3

    :cond_6
    move v4, v5

    :goto_3
    if-nez v4, :cond_7

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    const-string v6, ":"

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_8
    iget-object p3, p3, Lui/i;->e:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_9
    const-string p0, "apps_info"

    invoke-virtual {p1, p0, p2}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    move-object v1, p1

    goto :goto_7

    :sswitch_3
    const-string p2, "startMultiWindowGuideView"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_7

    :cond_a
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_11

    invoke-static {p0}, Lhi/a;->b1(Landroid/content/Context;)V

    goto :goto_7

    :sswitch_4
    const-string p0, "loggingAllApps"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    goto :goto_7

    :cond_b
    if-eqz p2, :cond_c

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    goto :goto_4

    :cond_c
    const/4 p0, -0x1

    :goto_4
    if-ge p0, v0, :cond_d

    goto :goto_7

    :cond_d
    sget-object v2, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    sget-object p1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result p1

    if-eqz p1, :cond_e

    sget-boolean p1, Lki/c;->a:Z

    invoke-static {}, Lki/b;->a()Z

    move-result p1

    if-eqz p1, :cond_e

    const-string p1, "EG_205_S1"

    goto :goto_5

    :cond_e
    const-string p1, "EG_205"

    :goto_5
    move-object v3, p1

    const-string v4, "EG_2020"

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    if-eq p0, v0, :cond_10

    const/4 p1, 0x2

    if-eq p0, p1, :cond_f

    const-string p0, "From Split view menu"

    goto :goto_6

    :cond_f
    const-string p0, "From App list in Split"

    goto :goto_6

    :cond_10
    const-string p0, "From Apps edge"

    :goto_6
    const-string p1, "detail"

    invoke-interface {v8, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v9, 0xc

    const/4 v10, 0x0

    invoke-static/range {v2 .. v10}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V

    :cond_11
    :goto_7
    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6b2fecac -> :sswitch_4
        -0x45d6a546 -> :sswitch_3
        -0x3d83a84a -> :sswitch_2
        0x1a9fa0bc -> :sswitch_1
        0x5b4f51da -> :sswitch_0
    .end sparse-switch
.end method

.method public final delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0
.end method

.method public final dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 0

    :try_start_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lti/w;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lti/w;->j()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lui/i;

    if-eqz p2, :cond_0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_1
    return-void
.end method

.method public final getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 0

    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final onCreate()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0

    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0
.end method
