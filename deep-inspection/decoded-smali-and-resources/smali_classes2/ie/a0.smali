.class public final Lie/a0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/recents/OverviewEventHandler;

.field public final synthetic i:Lie/b0;

.field public final synthetic j:Ljava/lang/ref/WeakReference;

.field public final synthetic k:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public final synthetic l:Lsf/b;


# direct methods
.method public constructor <init>(Lcom/honeyspace/recents/OverviewEventHandler;Lie/b0;Ljava/lang/ref/WeakReference;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Lsf/b;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lie/a0;->h:Lcom/honeyspace/recents/OverviewEventHandler;

    iput-object p2, p0, Lie/a0;->i:Lie/b0;

    iput-object p3, p0, Lie/a0;->j:Ljava/lang/ref/WeakReference;

    iput-object p4, p0, Lie/a0;->k:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput-object p5, p0, Lie/a0;->l:Lsf/b;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Lie/a0;

    iget-object v1, p0, Lie/a0;->h:Lcom/honeyspace/recents/OverviewEventHandler;

    iget-object v2, p0, Lie/a0;->i:Lie/b0;

    iget-object v3, p0, Lie/a0;->j:Ljava/lang/ref/WeakReference;

    iget-object v4, p0, Lie/a0;->k:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v5, p0, Lie/a0;->l:Lsf/b;

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lie/a0;-><init>(Lcom/honeyspace/recents/OverviewEventHandler;Lie/b0;Ljava/lang/ref/WeakReference;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Lsf/b;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lie/a0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lie/a0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lie/a0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lie/a0;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lie/a0;->h:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-virtual {p1}, Lcom/honeyspace/recents/OverviewEventHandler;->getOverviewCommand()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    new-instance v1, Lie/z;

    iget-object v3, p0, Lie/a0;->k:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v4, p0, Lie/a0;->l:Lsf/b;

    iget-object v5, p0, Lie/a0;->i:Lie/b0;

    iget-object v6, p0, Lie/a0;->j:Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v5, v6, v3, v4}, Lie/z;-><init>(Lie/b0;Ljava/lang/ref/WeakReference;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Lsf/b;)V

    iput v2, p0, Lie/a0;->e:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/SharedFlow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0
.end method
