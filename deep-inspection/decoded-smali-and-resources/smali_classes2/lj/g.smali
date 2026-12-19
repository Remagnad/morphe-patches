.class public final Llj/g;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:I

.field public final synthetic j:Llj/m;

.field public final synthetic k:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILlj/m;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput p1, p0, Llj/g;->i:I

    iput-object p2, p0, Llj/g;->j:Llj/m;

    iput-object p3, p0, Llj/g;->k:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    new-instance v0, Llj/g;

    iget-object v1, p0, Llj/g;->j:Llj/m;

    iget-object v2, p0, Llj/g;->k:Ljava/lang/String;

    iget p0, p0, Llj/g;->i:I

    invoke-direct {v0, p0, v1, v2, p2}, Llj/g;-><init>(ILlj/m;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Llj/g;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Llj/g;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Llj/g;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Llj/g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Llj/g;->e:I

    const/4 v2, 0x4

    const/4 v3, 0x2

    iget-object v4, p0, Llj/g;->k:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x1

    iget-object v8, p0, Llj/g;->j:Llj/m;

    if-eqz v1, :cond_4

    if-eq v1, v7, :cond_3

    if-eq v1, v3, :cond_2

    if-eq v1, v6, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object v1, p0, Llj/g;->h:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    iget-object v1, p0, Llj/g;->h:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    iget-object v1, p0, Llj/g;->h:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Llj/g;->h:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    sget-object v1, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    const/4 v9, 0x0

    invoke-static {v1, v9, v9, v6, v5}, Lcom/honeyspace/ui/common/Outcome$Companion;->start$default(Lcom/honeyspace/ui/common/Outcome$Companion;IZILjava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v1

    iput-object p1, p0, Llj/g;->h:Ljava/lang/Object;

    iput v7, p0, Llj/g;->e:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v1, p1

    :goto_0
    iget p1, p0, Llj/g;->i:I

    if-eqz p1, :cond_8

    if-eq p1, v7, :cond_6

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    goto :goto_3

    :cond_6
    invoke-static {v8}, Llj/m;->b(Llj/m;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object v1, p0, Llj/g;->h:Ljava/lang/Object;

    iput v6, p0, Llj/g;->e:I

    invoke-virtual {v8, p1, v4, p0}, Llj/m;->e(Ljava/util/ArrayList;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    return-object v0

    :cond_7
    :goto_1
    check-cast p1, Ljava/util/List;

    goto :goto_3

    :cond_8
    invoke-static {v8}, Llj/m;->a(Llj/m;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object v1, p0, Llj/g;->h:Ljava/lang/Object;

    iput v3, p0, Llj/g;->e:I

    invoke-virtual {v8, p1, v4, p0}, Llj/m;->e(Ljava/util/ArrayList;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_9

    return-object v0

    :cond_9
    :goto_2
    check-cast p1, Ljava/util/List;

    :goto_3
    iget-object v3, v8, Llj/m;->e:Landroid/content/Context;

    const-string v6, "context"

    invoke-static {v3, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "word"

    invoke-static {v4, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "items"

    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v6}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    :try_start_0
    invoke-static {v3, v4}, Lxn/s;->V(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-static {v4, p1}, Lxn/s;->K(Ljava/lang/String;Ljava/util/List;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v6

    goto :goto_6

    :cond_a
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_b
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lpi/f;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_c
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_d

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v11}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v11

    const-string v12, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v11, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v11, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v11

    invoke-static {v7, v11}, Lxn/s;->s(Lpi/f;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v11

    if-eqz v11, :cond_c

    goto :goto_5

    :cond_d
    move-object v10, v5

    :goto_5
    check-cast v10, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v10, :cond_b

    invoke-virtual {v6, v10}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lpi/e; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v3

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "getSearchResult : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v6, "AppsEdge.BixbySearchUtils"

    invoke-static {v6, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v4, p1}, Lxn/s;->K(Ljava/lang/String;Ljava/util/List;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v6

    :cond_e
    :goto_6
    iput-object v6, v8, Llj/m;->p:Ljava/util/List;

    sget-object p1, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {p1, v6}, Lcom/honeyspace/ui/common/Outcome$Companion;->success(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object p1

    iput-object v5, p0, Llj/g;->h:Ljava/lang/Object;

    iput v2, p0, Llj/g;->e:I

    invoke-interface {v1, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_f

    return-object v0

    :cond_f
    :goto_7
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
