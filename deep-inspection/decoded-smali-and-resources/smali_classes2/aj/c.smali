.class public final Laj/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lkotlinx/coroutines/flow/FlowCollector;

.field public final synthetic h:Laj/n;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/flow/FlowCollector;Laj/n;)V
    .locals 0

    iput-object p1, p0, Laj/c;->e:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p2, p0, Laj/c;->h:Laj/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p2, Laj/b;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Laj/b;

    iget v1, v0, Laj/b;->m:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Laj/b;->m:I

    goto :goto_0

    :cond_0
    new-instance v0, Laj/b;

    invoke-direct {v0, p0, p2}, Laj/b;-><init>(Laj/c;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Laj/b;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Laj/b;->m:I

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eqz v2, :cond_3

    if-eq v2, v3, :cond_2

    if-ne v2, v4, :cond_1

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Laj/b;->j:Ljava/util/Iterator;

    iget-object p1, v0, Laj/b;->i:Ljava/util/Collection;

    iget-object v2, v0, Laj/b;->h:Laj/n;

    iget-object v5, v0, Laj/b;->e:Laj/c;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v6, v0

    move-object v0, p1

    move-object p1, v5

    :goto_1
    move-object v5, v2

    move-object v2, v1

    move-object v1, v6

    goto :goto_4

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p2, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p1, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {p2, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    iget-object v5, p0, Laj/c;->h:Laj/n;

    if-eqz v2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lui/i;

    iget-object v5, v5, Laj/n;->k:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-virtual {v5, v2}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move-object v2, v5

    move-object v6, p1

    move-object p1, p0

    move-object p0, p2

    move-object p2, v6

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iput-object p1, v0, Laj/b;->e:Laj/c;

    iput-object v2, v0, Laj/b;->h:Laj/n;

    iput-object p2, v0, Laj/b;->i:Ljava/util/Collection;

    iput-object p0, v0, Laj/b;->j:Ljava/util/Iterator;

    iput v3, v0, Laj/b;->m:I

    invoke-static {v2, v5, v0}, Laj/n;->h(Laj/n;Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_5

    return-object v1

    :cond_5
    move-object v6, v0

    move-object v0, p2

    move-object p2, v5

    goto :goto_1

    :goto_4
    check-cast p2, Lcb/n;

    if-eqz p2, :cond_6

    invoke-interface {v0, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_6
    move-object p2, v0

    move-object v0, v1

    move-object v1, v2

    move-object v2, v5

    goto :goto_3

    :cond_7
    check-cast p2, Ljava/util/List;

    iget-object p0, p1, Laj/c;->e:Lkotlinx/coroutines/flow/FlowCollector;

    sget-object p1, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {p1, p2}, Lcom/honeyspace/ui/common/Outcome$Companion;->success(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object p1

    const/4 p2, 0x0

    iput-object p2, v0, Laj/b;->e:Laj/c;

    iput-object p2, v0, Laj/b;->h:Laj/n;

    iput-object p2, v0, Laj/b;->i:Ljava/util/Collection;

    iput-object p2, v0, Laj/b;->j:Ljava/util/Iterator;

    iput v4, v0, Laj/b;->m:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_8

    return-object v1

    :cond_8
    :goto_5
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Laj/c;->a(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
