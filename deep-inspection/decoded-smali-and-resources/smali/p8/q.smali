.class public final Lp8/q;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Ljava/lang/Boolean;

.field public final synthetic i:Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;

.field public final synthetic j:Lp8/w;


# direct methods
.method public constructor <init>(Ljava/lang/Boolean;Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;Lp8/w;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lp8/q;->h:Ljava/lang/Boolean;

    iput-object p2, p0, Lp8/q;->i:Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;

    iput-object p3, p0, Lp8/q;->j:Lp8/w;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lp8/q;

    iget-object v0, p0, Lp8/q;->i:Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;

    iget-object v1, p0, Lp8/q;->j:Lp8/w;

    iget-object p0, p0, Lp8/q;->h:Ljava/lang/Boolean;

    invoke-direct {p1, p0, v0, v1, p2}, Lp8/q;-><init>(Ljava/lang/Boolean;Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;Lp8/w;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lp8/q;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lp8/q;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lp8/q;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lp8/q;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;

    const-string v1, "enable"

    iget-object v3, p0, Lp8/q;->h:Ljava/lang/Boolean;

    invoke-static {v3, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iget-object v3, p0, Lp8/q;->i:Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;

    invoke-interface {v3}, Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;->getDimColorFromHomeUp()I

    move-result v4

    invoke-interface {v3}, Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;->getDimTransparencyFromHomeUp()I

    move-result v3

    invoke-direct {p1, v1, v4, v3}, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;-><init>(ZII)V

    iget-object v1, p0, Lp8/q;->j:Lp8/w;

    invoke-virtual {v1}, Lp8/y;->c()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v1

    iput v2, p0, Lp8/q;->e:I

    invoke-interface {v1, p1, p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->save(Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
