.class public final Lue/k0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Ljava/util/List;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public final synthetic j:I


# direct methods
.method public constructor <init>(Ljava/util/List;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lue/k0;->h:Ljava/util/List;

    iput-object p2, p0, Lue/k0;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput p3, p0, Lue/k0;->j:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lue/k0;

    iget-object v0, p0, Lue/k0;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget v1, p0, Lue/k0;->j:I

    iget-object p0, p0, Lue/k0;->h:Ljava/util/List;

    invoke-direct {p1, p0, v0, v1, p2}, Lue/k0;-><init>(Ljava/util/List;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lue/k0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lue/k0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lue/k0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lue/k0;->e:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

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

    const/4 p1, 0x0

    iget-object v1, p0, Lue/k0;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v4, p0, Lue/k0;->h:Ljava/util/List;

    if-eqz v4, :cond_2

    invoke-static {v1, v4}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->a(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Ljava/util/List;)V

    move-object v4, v2

    goto :goto_0

    :cond_2
    move-object v4, p1

    :goto_0
    if-nez v4, :cond_3

    iget-object v4, v1, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->e:Lfe/d;

    check-cast v4, Lce/l;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Lce/k;

    invoke-direct {v5, v4, v3, p1}, Lce/k;-><init>(Lce/l;ZLkotlin/coroutines/Continuation;)V

    invoke-static {v5}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iget-object v4, v4, Lce/l;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {p1, v4}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v4, Lue/j0;

    iget v5, p0, Lue/k0;->j:I

    invoke-direct {v4, v5, v1}, Lue/j0;-><init>(ILcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V

    iput v3, p0, Lue/k0;->e:I

    invoke-interface {p1, v4, p0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    return-object v2
.end method
