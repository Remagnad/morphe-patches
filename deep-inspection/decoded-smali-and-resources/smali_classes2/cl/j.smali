.class public final synthetic Lcl/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcl/j;->e:I

    iput-object p2, p0, Lcl/j;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    iget v0, p0, Lcl/j;->e:I

    const-string v1, "this$0"

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object p0, p0, Lcl/j;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Lcom/sec/android/app/launcher/search/SearchActivity;

    sget v0, Lcom/sec/android/app/launcher/search/SearchActivity;->t:I

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/search/SearchActivity;->d()V

    return-void

    :pswitch_1
    check-cast p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lil/b;->Companion:Lil/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lil/b;->access$getRestoreCoverWithMain$cp()Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "restoreCoverWithMain - "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Lil/b;->access$getRestoreCoverWithMain$cp()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lil/b;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lil/h;

    invoke-direct {v7, p0, v2}, Lil/h;-><init>(Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_0
    invoke-static {v3}, Lil/b;->access$setRestoreCoverWithMain$cp(Z)V

    :goto_0
    return-void

    :pswitch_2
    check-cast p0, Lcl/m;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Refresh expired: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "m"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v3}, Lp3/n;->setRefreshing(Z)V

    iget-object v0, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    invoke-virtual {v0, v3}, Lp3/n;->setEnabled(Z)V

    iput-object v2, p0, Lcl/m;->q:Landroid/os/Handler;

    :cond_1
    return-void

    :goto_1
    check-cast p0, Lcom/sec/android/app/launcher/search/dex/SearchService;

    sget v0, Lcom/sec/android/app/launcher/search/dex/SearchService;->u:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->k:Ljava/lang/String;

    const-string v1, "closeService"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/search/dex/SearchService;->stopUiSupportService()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
