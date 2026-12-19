.class public final Llk/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/lang/Object;

.field public h:Lkotlinx/coroutines/flow/FlowCollector;

.field public i:Lcom/honeyspace/ui/common/Outcome$Companion;

.field public j:I

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Llk/t;


# direct methods
.method public constructor <init>(Llk/t;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Llk/f;->l:Llk/t;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Llk/f;

    iget-object p0, p0, Llk/f;->l:Llk/t;

    invoke-direct {v0, p0, p2}, Llk/f;-><init>(Llk/t;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Llk/f;->k:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Llk/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Llk/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Llk/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Llk/f;->j:I

    const/4 v2, 0x1

    const/4 v3, 0x3

    const/4 v4, 0x0

    iget-object v5, p0, Llk/f;->l:Llk/t;

    const/4 v6, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_1
    iget-object v1, p0, Llk/f;->e:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/ui/common/Outcome$Companion;

    iget-object v2, p0, Llk/f;->k:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_2
    iget-object v1, p0, Llk/f;->e:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v2, p0, Llk/f;->k:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :pswitch_3
    iget-object v1, p0, Llk/f;->i:Lcom/honeyspace/ui/common/Outcome$Companion;

    iget-object v2, p0, Llk/f;->h:Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v3, p0, Llk/f;->e:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    iget-object v4, p0, Llk/f;->k:Ljava/lang/Object;

    check-cast v4, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_4
    iget-object v1, p0, Llk/f;->e:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/ui/common/util/GroupTask$Companion;

    iget-object v2, p0, Llk/f;->k:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_5
    iget-object v1, p0, Llk/f;->k:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_6
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Llk/f;->k:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    sget-object p1, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-static {p1, v4, v4, v3, v6}, Lcom/honeyspace/ui/common/Outcome$Companion;->start$default(Lcom/honeyspace/ui/common/Outcome$Companion;IZILjava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object p1

    iput-object v1, p0, Llk/f;->k:Ljava/lang/Object;

    iput v2, p0, Llk/f;->j:I

    invoke-interface {v1, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_0

    return-object v0

    :cond_0
    :goto_0
    sget-object p1, Lcom/honeyspace/ui/common/util/GroupTask;->Companion:Lcom/honeyspace/ui/common/util/GroupTask$Companion;

    iget-object v7, v5, Llk/t;->j:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    iput-object v1, p0, Llk/f;->k:Ljava/lang/Object;

    iput-object p1, p0, Llk/f;->e:Ljava/lang/Object;

    const/4 v8, 0x2

    iput v8, p0, Llk/f;->j:I

    invoke-static {v7, v4, p0, v2, v6}, Lcom/honeyspace/sdk/source/RecentTaskDataSource$DefaultImpls;->getRecentTaskData$default(Lcom/honeyspace/sdk/source/RecentTaskDataSource;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_1

    return-object v0

    :cond_1
    move-object v9, v1

    move-object v1, p1

    move-object p1, v2

    move-object v2, v9

    :goto_1
    check-cast p1, Ljava/util/List;

    iget-object v4, v5, Llk/t;->e:Landroid/content/Context;

    invoke-virtual {v1, p1, v4}, Lcom/honeyspace/ui/common/util/GroupTask$Companion;->convertTaskList(Ljava/util/List;Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    sget-object v1, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    iput-object v2, p0, Llk/f;->k:Ljava/lang/Object;

    iput-object p1, p0, Llk/f;->e:Ljava/lang/Object;

    iput-object v2, p0, Llk/f;->h:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object v1, p0, Llk/f;->i:Lcom/honeyspace/ui/common/Outcome$Companion;

    iput v3, p0, Llk/f;->j:I

    new-instance v3, Llk/p;

    invoke-direct {v3, v5, p1, v6}, Llk/p;-><init>(Llk/t;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    iget-object v4, v5, Llk/t;->p:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v4, v3, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_2

    return-object v0

    :cond_2
    move-object v4, v2

    move-object v9, v3

    move-object v3, p1

    move-object p1, v9

    :goto_2
    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/Outcome$Companion;->loading(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object p1

    iput-object v4, p0, Llk/f;->k:Ljava/lang/Object;

    iput-object v3, p0, Llk/f;->e:Ljava/lang/Object;

    iput-object v6, p0, Llk/f;->h:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object v6, p0, Llk/f;->i:Lcom/honeyspace/ui/common/Outcome$Companion;

    const/4 v1, 0x4

    iput v1, p0, Llk/f;->j:I

    invoke-interface {v2, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    move-object v1, v3

    move-object v2, v4

    :goto_3
    sget-object p1, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    iput-object v2, p0, Llk/f;->k:Ljava/lang/Object;

    iput-object p1, p0, Llk/f;->e:Ljava/lang/Object;

    const/4 v3, 0x5

    iput v3, p0, Llk/f;->j:I

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Llk/o;

    invoke-direct {v3, v5, v1, v6}, Llk/o;-><init>(Llk/t;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    iget-object v1, v5, Llk/t;->p:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v1, v3, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_4

    return-object v0

    :cond_4
    move-object v9, v1

    move-object v1, p1

    move-object p1, v9

    :goto_4
    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/Outcome$Companion;->success(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object p1

    iput-object v6, p0, Llk/f;->k:Ljava/lang/Object;

    iput-object v6, p0, Llk/f;->e:Ljava/lang/Object;

    const/4 v1, 0x6

    iput v1, p0, Llk/f;->j:I

    invoke-interface {v2, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_5

    return-object v0

    :cond_5
    :goto_5
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
