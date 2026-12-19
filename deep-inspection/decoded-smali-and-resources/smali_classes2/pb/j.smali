.class public final Lpb/j;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

.field public final synthetic i:J

.field public final synthetic j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;JLjava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lpb/j;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    iput-wide p2, p0, Lpb/j;->i:J

    iput-object p4, p0, Lpb/j;->j:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lpb/j;

    iget-object v1, p0, Lpb/j;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    iget-wide v2, p0, Lpb/j;->i:J

    iget-object v4, p0, Lpb/j;->j:Ljava/lang/String;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lpb/j;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;JLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lpb/j;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lpb/j;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lpb/j;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lpb/j;->e:I

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v1, :cond_4

    if-eq v1, v6, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lpb/j;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    iget-wide v7, p0, Lpb/j;->i:J

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v9, "loadItems() called - "

    invoke-direct {v1, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lpb/j;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    iget-object v1, p1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    new-instance v7, Lpb/h;

    invoke-direct {v7, p1, v5}, Lpb/h;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Lkotlin/coroutines/Continuation;)V

    iput v6, p0, Lpb/j;->e:I

    invoke-static {v1, v7, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_0
    iget-wide v7, p0, Lpb/j;->i:J

    iput v4, p0, Lpb/j;->e:I

    invoke-static {v7, v8, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    return-object v0

    :cond_6
    :goto_1
    iget-object p1, p0, Lpb/j;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_7

    goto :goto_2

    :cond_7
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eq p1, v6, :cond_8

    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_8
    iget-object p1, p0, Lpb/j;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    iput v3, p0, Lpb/j;->e:I

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->k:Lmb/a;

    check-cast p1, Ljb/d;

    invoke-virtual {p1, p0}, Ljb/d;->e(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_9

    return-object v0

    :cond_9
    :goto_3
    check-cast p1, Ljava/util/List;

    iget-object v1, p0, Lpb/j;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    iget-object v3, v1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->v:Ljava/util/ArrayList;

    monitor-enter v3

    :try_start_0
    iget-object v4, v1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->v:Ljava/util/ArrayList;

    invoke-static {v4}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    iget-object v6, v1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->v:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Llb/a;

    invoke-static {v1, v6}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->a(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Llb/a;)Z

    move-result v7

    if-nez v7, :cond_a

    iget-object v7, v6, Llb/a;->h:Lcom/honeyspace/ui/common/util/GroupTask;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "loadItem : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v4, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b

    iget-object v7, v1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->v:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_b
    iget-object v7, v1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->v:Ljava/util/ArrayList;

    invoke-interface {v4, v6}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v6

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_c
    iget-object p1, v1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->v:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v4, 0x0

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v7, v4, 0x1

    if-ltz v4, :cond_d

    check-cast v6, Llb/a;

    iput v4, v6, Llb/a;->i:I

    move v4, v7

    goto :goto_5

    :cond_d
    invoke-static {}, Luh/a;->k0()V

    throw v5

    :cond_e
    invoke-static {p1}, Lnm/m;->G0(Ljava/lang/Iterable;)Ljava/util/ArrayList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v3

    iget-object p1, p0, Lpb/j;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    iget-object v1, p1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    new-instance v3, Lpb/i;

    iget-object v4, p0, Lpb/j;->j:Ljava/lang/String;

    invoke-direct {v3, p1, v4, v5}, Lpb/i;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput v2, p0, Lpb/j;->e:I

    invoke-static {v1, v3, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_f

    return-object v0

    :cond_f
    :goto_6
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v3

    throw p0
.end method
