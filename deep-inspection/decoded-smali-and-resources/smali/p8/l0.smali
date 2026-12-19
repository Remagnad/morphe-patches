.class public final Lp8/l0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final synthetic i:Lp8/u0;


# direct methods
.method public constructor <init>(Lp8/u0;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p2, p0, Lp8/l0;->h:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p1, p0, Lp8/l0;->i:Lp8/u0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lp8/l0;

    iget-object v0, p0, Lp8/l0;->h:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object p0, p0, Lp8/l0;->i:Lp8/u0;

    invoke-direct {p1, p0, v0, p2}, Lp8/l0;-><init>(Lp8/u0;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lp8/l0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lp8/l0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lp8/l0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lp8/l0;->e:I

    iget-object v2, p0, Lp8/l0;->h:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getFinderAccess()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->getShowNotification()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lp8/l0;->i:Lp8/u0;

    invoke-virtual {p1}, Lp8/u0;->f()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p1

    iput v4, p0, Lp8/l0;->e:I

    const-string v1, "pref_notification_panel_setting"

    invoke-interface {p1, v1, v4, p0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->save(Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x7

    const/4 v9, 0x0

    move-object v4, v1

    invoke-direct/range {v4 .. v9}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;-><init>(ZZZILkotlin/jvm/internal/f;)V

    iput v3, p0, Lp8/l0;->e:I

    invoke-interface {p1, v1, p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->save(Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
