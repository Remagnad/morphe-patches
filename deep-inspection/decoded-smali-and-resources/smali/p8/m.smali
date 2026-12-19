.class public final Lp8/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/util/HashMap;

.field public final h:Lum/a;

.field public final i:Lum/a;

.field public final j:Ljava/lang/String;

.field public k:Z

.field public l:F

.field public m:Z

.field public n:Z

.field public final o:Lp8/k;

.field public final p:Lp8/k;

.field public final q:Lp8/k;

.field public final r:Lp8/k;


# direct methods
.method public constructor <init>(Ljava/util/HashMap;Lp8/s;Lp8/s;)V
    .locals 1

    const-string v0, "pluginMap"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp8/m;->e:Ljava/util/HashMap;

    iput-object p2, p0, Lp8/m;->h:Lum/a;

    iput-object p3, p0, Lp8/m;->i:Lum/a;

    const-string p1, "IconSettingConsumer"

    iput-object p1, p0, Lp8/m;->j:Ljava/lang/String;

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lp8/m;->l:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Lp8/m;->m:Z

    iput-boolean p1, p0, Lp8/m;->n:Z

    new-instance p2, Lp8/k;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lp8/k;-><init>(Lp8/m;I)V

    iput-object p2, p0, Lp8/m;->o:Lp8/k;

    new-instance p2, Lp8/k;

    invoke-direct {p2, p0, p1}, Lp8/k;-><init>(Lp8/m;I)V

    iput-object p2, p0, Lp8/m;->p:Lp8/k;

    new-instance p1, Lp8/k;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Lp8/k;-><init>(Lp8/m;I)V

    iput-object p1, p0, Lp8/m;->q:Lp8/k;

    new-instance p1, Lp8/k;

    const/4 p2, 0x3

    invoke-direct {p1, p0, p2}, Lp8/k;-><init>(Lp8/m;I)V

    iput-object p1, p0, Lp8/m;->r:Lp8/k;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 10

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lp8/m;->e:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lp8/x;

    if-eqz v1, :cond_2

    iget-object v1, v1, Lp8/x;->b:Lcom/sec/android/app/launcher/plugins/Plugin;

    instance-of v2, v1, Lcom/sec/android/app/launcher/plugins/icon/IconSettingProviderPlugin;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    check-cast v1, Lcom/sec/android/app/launcher/plugins/icon/IconSettingProviderPlugin;

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    if-eqz v1, :cond_2

    iget-object v1, p0, Lp8/m;->i:Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;->getEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    iput-boolean v1, p0, Lp8/m;->k:Z

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lp8/m;->l:F

    iput-boolean v0, p0, Lp8/m;->m:Z

    iput-boolean v0, p0, Lp8/m;->n:Z

    :cond_1
    iget-object v0, p0, Lp8/m;->h:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    if-eqz v4, :cond_2

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lp8/l;

    invoke-direct {v7, p0, v3}, Lp8/l;-><init>(Lp8/m;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lp8/m;->j:Ljava/lang/String;

    return-object p0
.end method
