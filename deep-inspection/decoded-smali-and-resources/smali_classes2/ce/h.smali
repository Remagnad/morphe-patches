.class public final Lce/h;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lce/j;

.field public h:Ljava/util/Iterator;

.field public i:Lkotlinx/coroutines/flow/FlowCollector;

.field public j:I

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/util/List;

.field public final synthetic m:Lce/j;


# direct methods
.method public constructor <init>(Ljava/util/List;Lce/j;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lce/h;->l:Ljava/util/List;

    iput-object p2, p0, Lce/h;->m:Lce/j;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lce/h;

    iget-object v1, p0, Lce/h;->l:Ljava/util/List;

    iget-object p0, p0, Lce/h;->m:Lce/j;

    invoke-direct {v0, v1, p0, p2}, Lce/h;-><init>(Ljava/util/List;Lce/j;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lce/h;->k:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lce/h;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lce/h;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lce/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lce/h;->j:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lce/h;->h:Ljava/util/Iterator;

    iget-object v4, p0, Lce/h;->e:Lce/j;

    iget-object v5, p0, Lce/h;->k:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object v1, p0, Lce/h;->i:Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v4, p0, Lce/h;->h:Ljava/util/Iterator;

    iget-object v5, p0, Lce/h;->e:Lce/j;

    iget-object v6, p0, Lce/h;->k:Ljava/lang/Object;

    check-cast v6, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v8, v5

    move-object v5, v1

    move-object v1, v4

    move-object v4, v8

    goto :goto_1

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lce/h;->k:Ljava/lang/Object;

    move-object v5, p1

    check-cast v5, Lkotlinx/coroutines/flow/FlowCollector;

    iget-object p1, p0, Lce/h;->l:Ljava/util/List;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    iget-object v4, p0, Lce/h;->m:Lce/j;

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/shared/recents/model/Task;

    iget-object p1, p1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    const-string v6, "it.key"

    invoke-static {p1, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v5, p0, Lce/h;->k:Ljava/lang/Object;

    iput-object v4, p0, Lce/h;->e:Lce/j;

    iput-object v1, p0, Lce/h;->h:Ljava/util/Iterator;

    iput-object v5, p0, Lce/h;->i:Lkotlinx/coroutines/flow/FlowCollector;

    iput v3, p0, Lce/h;->j:I

    invoke-static {v4, p1, p0}, Lce/j;->a(Lce/j;Lcom/android/systemui/shared/recents/model/Task$TaskKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    move-object v6, v5

    :goto_1
    iput-object v6, p0, Lce/h;->k:Ljava/lang/Object;

    iput-object v4, p0, Lce/h;->e:Lce/j;

    iput-object v1, p0, Lce/h;->h:Ljava/util/Iterator;

    const/4 v7, 0x0

    iput-object v7, p0, Lce/h;->i:Lkotlinx/coroutines/flow/FlowCollector;

    iput v2, p0, Lce/h;->j:I

    invoke-interface {v5, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    move-object v5, v6

    goto :goto_0

    :cond_5
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
