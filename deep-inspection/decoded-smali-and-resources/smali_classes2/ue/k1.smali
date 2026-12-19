.class public final Lue/k1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/ArrayList;

.field public h:I

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

.field public final synthetic k:Ljava/util/List;

.field public final synthetic l:Lcom/honeyspace/ui/common/util/SplitBounds;

.field public final synthetic m:Lum/f;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lue/k1;->j:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iput-object p2, p0, Lue/k1;->k:Ljava/util/List;

    iput-object p3, p0, Lue/k1;->l:Lcom/honeyspace/ui/common/util/SplitBounds;

    iput-object p4, p0, Lue/k1;->m:Lum/f;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance v6, Lue/k1;

    iget-object v1, p0, Lue/k1;->j:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v2, p0, Lue/k1;->k:Ljava/util/List;

    iget-object v3, p0, Lue/k1;->l:Lcom/honeyspace/ui/common/util/SplitBounds;

    iget-object v4, p0, Lue/k1;->m:Lum/f;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lue/k1;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lue/k1;->i:Ljava/lang/Object;

    return-object v6
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lue/k1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lue/k1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lue/k1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lue/k1;->h:I

    iget-object v4, p0, Lue/k1;->j:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lue/k1;->e:Ljava/util/ArrayList;

    iget-object v1, p0, Lue/k1;->i:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v3, v0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lue/k1;->i:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v4, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->h:Lfe/c;

    check-cast v3, Lce/j;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, p0, Lue/k1;->k:Ljava/util/List;

    const-string v6, "taskList"

    invoke-static {v5, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Lce/h;

    const/4 v7, 0x0

    invoke-direct {v6, v5, v3, v7}, Lce/h;-><init>(Ljava/util/List;Lce/j;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v3

    new-instance v5, Lue/i1;

    const/4 v6, 0x0

    invoke-direct {v5, v6, p1}, Lue/i1;-><init>(ILjava/util/ArrayList;)V

    iput-object v1, p0, Lue/k1;->i:Ljava/lang/Object;

    iput-object p1, p0, Lue/k1;->e:Ljava/util/ArrayList;

    iput v2, p0, Lue/k1;->h:I

    invoke-interface {v3, v5, p0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_2

    return-object v0

    :cond_2
    move-object v3, p1

    :goto_0
    iget-object p1, v4, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->k:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v0, 0x0

    new-instance v9, Lue/j1;

    iget-object v5, p0, Lue/k1;->l:Lcom/honeyspace/ui/common/util/SplitBounds;

    iget-object v6, p0, Lue/k1;->m:Lum/f;

    iget-object v7, p0, Lue/k1;->k:Ljava/util/List;

    const/4 v8, 0x0

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lue/j1;-><init>(Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x2

    const/4 v10, 0x0

    move-object v5, v1

    move-object v6, p1

    move-object v7, v0

    move-object v8, v9

    move v9, p0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
