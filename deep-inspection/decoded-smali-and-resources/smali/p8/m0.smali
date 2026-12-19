.class public final Lp8/m0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Z

.field public final synthetic i:Lp8/u0;

.field public final synthetic j:Lkotlin/jvm/internal/v;

.field public final synthetic k:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final synthetic l:Z


# direct methods
.method public constructor <init>(ZLp8/u0;Lkotlin/jvm/internal/v;Lcom/honeyspace/sdk/source/PreferenceDataSource;ZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-boolean p1, p0, Lp8/m0;->h:Z

    iput-object p2, p0, Lp8/m0;->i:Lp8/u0;

    iput-object p3, p0, Lp8/m0;->j:Lkotlin/jvm/internal/v;

    iput-object p4, p0, Lp8/m0;->k:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-boolean p5, p0, Lp8/m0;->l:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Lp8/m0;

    iget-boolean v1, p0, Lp8/m0;->h:Z

    iget-object v2, p0, Lp8/m0;->i:Lp8/u0;

    iget-object v3, p0, Lp8/m0;->j:Lkotlin/jvm/internal/v;

    iget-object v4, p0, Lp8/m0;->k:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-boolean v5, p0, Lp8/m0;->l:Z

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lp8/m0;-><init>(ZLp8/u0;Lkotlin/jvm/internal/v;Lcom/honeyspace/sdk/source/PreferenceDataSource;ZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lp8/m0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lp8/m0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lp8/m0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lp8/m0;->e:I

    iget-boolean v2, p0, Lp8/m0;->h:Z

    const/4 v3, 0x3

    const/4 v4, 0x2

    iget-object v5, p0, Lp8/m0;->j:Lkotlin/jvm/internal/v;

    const/4 v6, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v6, :cond_1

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

    const-string p1, "pref_notification_panel_setting"

    const/4 v1, 0x0

    iget-object v7, p0, Lp8/m0;->i:Lp8/u0;

    if-eqz v2, :cond_3

    invoke-virtual {v7}, Lp8/u0;->f()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getShowNotificationPanel()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_4

    iput-boolean v6, v5, Lkotlin/jvm/internal/v;->e:Z

    invoke-virtual {v7}, Lp8/u0;->f()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v4

    iput v6, p0, Lp8/m0;->e:I

    invoke-interface {v4, p1, v1, p0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->save(Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_3
    iget-boolean v8, v5, Lkotlin/jvm/internal/v;->e:Z

    if-eqz v8, :cond_4

    iput-boolean v1, v5, Lkotlin/jvm/internal/v;->e:Z

    invoke-virtual {v7}, Lp8/u0;->f()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v1

    iput v4, p0, Lp8/m0;->e:I

    invoke-interface {v1, p1, v6, p0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->save(Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_0
    iget-object p1, p0, Lp8/m0;->k:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    iget-boolean v4, p0, Lp8/m0;->l:Z

    iget-boolean v5, v5, Lkotlin/jvm/internal/v;->e:Z

    invoke-direct {v1, v2, v4, v5}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;-><init>(ZZZ)V

    iput v3, p0, Lp8/m0;->e:I

    invoke-interface {p1, v1, p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->save(Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_5

    return-object v0

    :cond_5
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
