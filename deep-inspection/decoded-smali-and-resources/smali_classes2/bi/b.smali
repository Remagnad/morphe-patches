.class public final Lbi/b;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lbi/b;->h:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lbi/b;

    iget-object p0, p0, Lbi/b;->h:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;

    invoke-direct {p1, p0, p2}, Lbi/b;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lbi/b;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lbi/b;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lbi/b;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lbi/b;->e:I

    iget-object v2, p0, Lbi/b;->h:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iput v3, p0, Lbi/b;->e:I

    invoke-static {v2, p0}, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;->a(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;->j:I

    iget-object p0, v2, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz p0, :cond_3

    sget-object p1, Lki/a;->g:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/SettingsKey;->getDef()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    :cond_3
    iget-object p0, v2, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz p1, :cond_4

    sget-object v0, Lki/a;->h:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/SettingsKey;->getDef()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    :cond_4
    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz p1, :cond_5

    sget-object v0, Lki/a;->i:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/SettingsKey;->getDef()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    :cond_5
    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz p0, :cond_6

    sget-object p1, Lki/a;->f:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/SettingsKey;->getDef()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    :cond_6
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
