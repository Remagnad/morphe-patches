.class public final Lfi/a;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;

.field public final synthetic h:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lfi/a;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;

    iput-object p2, p0, Lfi/a;->h:Landroid/content/Context;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lfi/a;

    iget-object v0, p0, Lfi/a;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;

    iget-object p0, p0, Lfi/a;->h:Landroid/content/Context;

    invoke-direct {p1, v0, p0, p2}, Lfi/a;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lfi/a;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lfi/a;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lfi/a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lfi/a;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;

    iget-object v0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;->preferencesHelper:Lwi/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object p0, p0, Lfi/a;->h:Landroid/content/Context;

    const-string v2, "is_first_launch"

    invoke-static {p0, v2, v0}, Lwi/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    const-string v0, "globalSettingsDataSource"

    if-eqz p0, :cond_3

    sget-object v2, Lki/a;->g:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/SettingsKey;->getDef()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p0, v2, v3}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz p0, :cond_2

    sget-object v2, Lki/a;->h:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/SettingsKey;->getDef()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p0, v2, v3}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz p0, :cond_1

    sget-object v2, Lki/a;->i:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/SettingsKey;->getDef()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p0, v2, v3}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz p0, :cond_0

    sget-object p1, Lki/a;->f:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/SettingsKey;->getDef()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    const-string p0, "preferencesHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
