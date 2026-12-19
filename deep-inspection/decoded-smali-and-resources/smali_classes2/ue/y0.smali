.class public final Lue/y0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

.field public h:Ljava/util/Iterator;

.field public i:Z

.field public j:I

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/util/List;

.field public final synthetic m:Z

.field public final synthetic n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;


# direct methods
.method public constructor <init>(Ljava/util/List;ZLcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lue/y0;->l:Ljava/util/List;

    iput-boolean p2, p0, Lue/y0;->m:Z

    iput-object p3, p0, Lue/y0;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    new-instance v0, Lue/y0;

    iget-boolean v1, p0, Lue/y0;->m:Z

    iget-object v2, p0, Lue/y0;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object p0, p0, Lue/y0;->l:Ljava/util/List;

    invoke-direct {v0, p0, v1, v2, p2}, Lue/y0;-><init>(Ljava/util/List;ZLcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lue/y0;->k:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lue/y0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lue/y0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lue/y0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lue/y0;->j:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-boolean v1, p0, Lue/y0;->i:Z

    iget-object v3, p0, Lue/y0;->h:Ljava/util/Iterator;

    iget-object v4, p0, Lue/y0;->e:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v5, p0, Lue/y0;->k:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lue/y0;->k:Ljava/lang/Object;

    move-object v5, p1

    check-cast v5, Lkotlinx/coroutines/flow/FlowCollector;

    iget-object p1, p0, Lue/y0;->l:Ljava/util/List;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    iget-boolean v1, p0, Lue/y0;->m:Z

    iget-object v4, p0, Lue/y0;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/shared/recents/model/Task;

    if-eqz v1, :cond_3

    iget-object v6, v4, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->t:Lmm/j;

    invoke-virtual {v6}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;

    invoke-interface {v6, p1}, Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;->isAppLocked(Lcom/android/systemui/shared/recents/model/Task;)Z

    move-result p1

    if-eqz p1, :cond_3

    move p1, v2

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object v5, p0, Lue/y0;->k:Ljava/lang/Object;

    iput-object v4, p0, Lue/y0;->e:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iput-object v3, p0, Lue/y0;->h:Ljava/util/Iterator;

    iput-boolean v1, p0, Lue/y0;->i:Z

    iput v2, p0, Lue/y0;->j:I

    invoke-interface {v5, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
