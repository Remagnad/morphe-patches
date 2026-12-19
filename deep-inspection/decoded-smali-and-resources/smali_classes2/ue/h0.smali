.class public final Lue/h0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public final synthetic i:I

.field public final synthetic j:Ljava/util/function/Consumer;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILjava/util/function/Consumer;)V
    .locals 0

    iput-object p1, p0, Lue/h0;->e:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lue/h0;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput p3, p0, Lue/h0;->i:I

    iput-object p4, p0, Lue/h0;->j:Ljava/util/function/Consumer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    check-cast p1, Ljava/util/List;

    iget-object v0, p0, Lue/h0;->e:Lkotlinx/coroutines/CoroutineScope;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    sget-object v6, Lmm/n;->a:Lmm/n;

    const/4 v1, 0x0

    iget-object v2, p0, Lue/h0;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v3, p0, Lue/h0;->j:Ljava/util/function/Consumer;

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/util/GroupTask;->getTasks()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v4, v4, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v4, v4, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    iget v5, p0, Lue/h0;->i:I

    if-ne v4, v5, :cond_1

    iget-object p0, v2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->o:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance p1, Lue/f0;

    invoke-direct {p1, v3, v1}, Lue/f0;-><init>(Ljava/util/function/Consumer;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_2
    iget-object v7, p0, Lue/h0;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v8, v2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->o:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v9, 0x0

    new-instance v10, Lue/g0;

    invoke-direct {v10, v3, v1}, Lue/g0;-><init>(Ljava/util/function/Consumer;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x2

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_0
    return-object v6
.end method
