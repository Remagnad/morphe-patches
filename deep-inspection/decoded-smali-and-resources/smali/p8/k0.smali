.class public final synthetic Lp8/k0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lp8/k0;->a:I

    iput-object p2, p0, Lp8/k0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 13

    iget v0, p0, Lp8/k0;->a:I

    iget-object p0, p0, Lp8/k0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    move-object v3, p0

    check-cast v3, Lp8/u0;

    check-cast p1, Ljava/lang/Boolean;

    check-cast p2, Ljava/lang/Integer;

    const-string p0, "this$0"

    invoke-static {v3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "FinderAccessPlugin  "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3}, Lp8/y;->c()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v5

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_4

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-nez p0, :cond_1

    goto :goto_3

    :cond_1
    :goto_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    and-int/lit8 p0, p0, 0x2

    const/4 p1, 0x1

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    move v2, p1

    goto :goto_1

    :cond_2
    move v2, v0

    :goto_1
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_3

    move v6, p1

    goto :goto_2

    :cond_3
    move v6, v0

    :goto_2
    new-instance v4, Lkotlin/jvm/internal/v;

    invoke-direct {v4}, Lkotlin/jvm/internal/v;-><init>()V

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getFinderAccess()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->getShowNotification()Z

    move-result p0

    iput-boolean p0, v4, Lkotlin/jvm/internal/v;->e:Z

    iget-object p0, v3, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz p0, :cond_6

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lp8/m0;

    const/4 v7, 0x0

    move-object v1, v10

    invoke-direct/range {v1 .. v7}, Lp8/m0;-><init>(ZLp8/u0;Lkotlin/jvm/internal/v;Lcom/honeyspace/sdk/source/PreferenceDataSource;ZLkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    move-object v7, p0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_4

    :cond_4
    :goto_3
    invoke-interface {v5}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getFinderAccess()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->getInHome()Z

    move-result p0

    if-nez p0, :cond_5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getFinderAccess()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->getInApps()Z

    move-result p0

    if-eqz p0, :cond_6

    :cond_5
    iget-object v6, v3, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v6, :cond_6

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lp8/l0;

    const/4 p0, 0x0

    invoke-direct {v9, v3, v5, p0}, Lp8/l0;-><init>(Lp8/u0;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_6
    :goto_4
    return-void

    :goto_5
    check-cast p0, Ljava/io/PrintWriter;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lcom/sec/android/app/launcher/plugins/PluginInstanceManager;

    invoke-static {p0, p1, p2}, Lcom/sec/android/app/launcher/plugins/PluginManagerImpl;->a(Ljava/io/PrintWriter;Ljava/lang/String;Lcom/sec/android/app/launcher/plugins/PluginInstanceManager;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
