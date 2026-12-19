.class public final Lja/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/PluginListener;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/sdk/HoneySharedData;

.field public globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final h:Lkotlinx/coroutines/CoroutineScope;

.field public hPluginManager:Lcom/honeyspace/common/plugin/HPluginManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final i:Ljava/lang/String;

.field public j:Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

.field public final k:Lja/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "honeySharedData"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "spaceScope"

    invoke-static {p3, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lja/d;->e:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p3, p0, Lja/d;->h:Lkotlinx/coroutines/CoroutineScope;

    const-string p1, "MonetizePluginListener"

    iput-object p1, p0, Lja/d;->i:Ljava/lang/String;

    new-instance p1, Lja/a;

    invoke-direct {p1, p0}, Lja/a;-><init>(Lja/d;)V

    iput-object p1, p0, Lja/d;->k:Lja/a;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    iget-object p0, p0, Lja/d;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz p0, :cond_2

    sget-object v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->INSTANCE:Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->getKEY_DISCOVER_STATUS_SETTING()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_1

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0

    :cond_2
    const-string p0, "globalSettingsDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final b(Z)V
    .locals 3

    iget-object v0, p0, Lja/d;->j:Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    if-nez v0, :cond_4

    sget-boolean v0, Lcom/sec/android/app/launcher/plugins/Rune;->APPS_SUPPORT_DISCOVER_TAB:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const-string v1, "hPluginManager"

    const-class v2, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lja/d;->hPluginManager:Lcom/honeyspace/common/plugin/HPluginManager;

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    invoke-interface {p1, p0, v2, v0}, Lcom/honeyspace/common/plugin/HPluginManager;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    goto :goto_0

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object p0, p0, Lja/d;->hPluginManager:Lcom/honeyspace/common/plugin/HPluginManager;

    if-eqz p0, :cond_3

    invoke-interface {p0, v2}, Lcom/honeyspace/common/plugin/HPluginManager;->removePluginListener(Ljava/lang/Class;)V

    goto :goto_0

    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_4
    :goto_0
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lja/d;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final onPluginConnected(Lcom/sec/android/app/launcher/plugins/Plugin;Landroid/content/Context;)V
    .locals 6

    check-cast p1, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    sget-boolean p2, Lcom/sec/android/app/launcher/plugins/Rune;->APPS_SUPPORT_DISCOVER_TAB:Z

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lja/d;->a()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onPluginConnected() plugin: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lja/d;->h:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lja/c;

    const/4 p2, 0x0

    const/4 v4, 0x1

    invoke-direct {v3, p0, v4, p2}, Lja/c;-><init>(Lja/d;ZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iput-object p1, p0, Lja/d;->j:Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    if-eqz p1, :cond_1

    iget-object p0, p0, Lja/d;->k:Lja/a;

    invoke-interface {p1, p0}, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;->setPluginCallback(Lcom/sec/android/app/launcher/plugins/monetize/Monetize$Callback;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final onPluginDisconnected(Lcom/sec/android/app/launcher/plugins/Plugin;)V
    .locals 8

    check-cast p1, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    invoke-super {p0, p1}, Lcom/sec/android/app/launcher/plugins/PluginListener;->onPluginDisconnected(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lja/d;->a()Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;->onListenerDisconnected(Z)V

    :cond_0
    iget-object v1, p0, Lja/d;->h:Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lja/c;

    const/4 v0, 0x0

    const/4 v7, 0x0

    invoke-direct {v4, p0, v0, v7}, Lja/c;-><init>(Lja/d;ZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_1

    invoke-interface {p1, v7}, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;->setPluginCallback(Lcom/sec/android/app/launcher/plugins/monetize/Monetize$Callback;)V

    :cond_1
    iput-object v7, p0, Lja/d;->j:Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    return-void
.end method
