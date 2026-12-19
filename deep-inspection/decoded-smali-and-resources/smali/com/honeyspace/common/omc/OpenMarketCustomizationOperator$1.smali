.class final Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/common/utils/BroadcastDispatcher;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.common.omc.OpenMarketCustomizationOperator$1"
    f = "OpenMarketCustomizationOperator.kt"
    i = {}
    l = {
        0x57
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->this$0:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;

    iget-object p0, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->this$0:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;-><init>(Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Landroid/content/Intent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Landroid/content/Intent;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->invoke(Landroid/content/Intent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->label:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->this$0:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-static {p1}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;->access$getAllAppsItems(Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;)Ljava/util/List;

    move-result-object p1

    iget-object v1, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->this$0:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-static {v1}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;->access$getAllHomeItems(Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;)Ljava/util/List;

    move-result-object v1

    if-eqz p1, :cond_7

    if-nez v1, :cond_2

    goto/16 :goto_2

    :cond_2
    invoke-static {v1, p1}, Lnm/m;->P0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    return-object v2

    :cond_3
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->this$0:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-static {v1}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;->access$getOpenMarketCustomization$p(Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;)Lcom/honeyspace/common/omc/OpenMarketCustomization;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-interface {v1}, Lcom/honeyspace/common/omc/OpenMarketCustomization;->getUri()Landroid/net/Uri;

    move-result-object v1

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    move-object v6, v1

    iget-object v1, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->this$0:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-static {v1, p1, v7}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;->access$addOmcItems(Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;Ljava/util/List;Ljava/util/List;)V

    iget-object p1, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->this$0:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "refresh - found omc items : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    xor-int/2addr v4, v3

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->this$0:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-virtual {v4}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;->getContext()Landroid/content/Context;

    move-result-object v5

    new-instance v8, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1$1;

    invoke-direct {v8, p1}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1$1;-><init>(Ljava/util/List;)V

    new-instance v9, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1$2;

    invoke-direct {v9, v1}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1$2;-><init>(Ljava/util/List;)V

    invoke-virtual/range {v4 .. v9}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;->updateItemInfo(Landroid/content/Context;Landroid/net/Uri;Ljava/util/List;Lum/c;Lum/c;)V

    goto :goto_1

    :cond_5
    iget-object v4, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->this$0:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    const-string v5, "refresh is fail"

    invoke-static {v4, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    xor-int/2addr v4, v3

    if-nez v4, :cond_6

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    xor-int/2addr v4, v3

    if-eqz v4, :cond_7

    :cond_6
    iget-object v4, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->this$0:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-static {v4}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;->access$getHoneySharedData$p(Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;)Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object v4

    const-string v5, "UpdateOMCItems"

    invoke-static {v4, v5}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    if-eqz v4, :cond_7

    new-instance v5, Lcom/honeyspace/sdk/source/entity/OMCRefreshEventData;

    invoke-static {p1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-static {v1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v5, p1, v1}, Lcom/honeyspace/sdk/source/entity/OMCRefreshEventData;-><init>(Ljava/util/List;Ljava/util/List;)V

    iput v3, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$1;->label:I

    invoke-interface {v4, v5, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_7

    return-object v0

    :cond_7
    :goto_2
    return-object v2
.end method
