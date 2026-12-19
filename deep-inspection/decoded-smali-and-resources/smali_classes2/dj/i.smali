.class public final Ldj/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lkotlinx/coroutines/flow/FlowCollector;

.field public final synthetic h:Ldj/y;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/flow/FlowCollector;Ldj/y;)V
    .locals 0

    iput-object p1, p0, Ldj/i;->e:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p2, p0, Ldj/i;->h:Ldj/y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p2, Ldj/h;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Ldj/h;

    iget v1, v0, Ldj/h;->h:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldj/h;->h:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldj/h;

    invoke-direct {v0, p0, p2}, Ldj/h;-><init>(Ldj/i;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Ldj/h;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ldj/h;->h:I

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
    iget-object p0, v0, Ldj/h;->o:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iget-object p1, v0, Ldj/h;->n:Ljava/util/Collection;

    iget-object v2, v0, Ldj/h;->m:Ljava/util/Iterator;

    iget-object v5, v0, Ldj/h;->l:Ljava/util/Collection;

    iget-object v6, v0, Ldj/h;->k:Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v7, v0, Ldj/h;->i:Ldj/i;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    check-cast p1, Ljava/util/List;

    new-instance p2, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p1, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {p2, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iget-object v2, p0, Ldj/i;->e:Lkotlinx/coroutines/flow/FlowCollector;

    move-object v6, v2

    move-object v2, p1

    move-object p1, p2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lui/i;

    iget-object v5, p0, Ldj/i;->h:Ldj/y;

    iget-object v5, v5, Ldj/y;->l:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-virtual {v5, p2}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object v5

    instance-of v7, v5, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;

    if-eqz v7, :cond_6

    iget-object v7, p0, Ldj/i;->h:Ldj/y;

    iget-object v7, v7, Ldj/y;->k:Lui/b;

    iget p2, p2, Lui/i;->a:I

    iput-object p0, v0, Ldj/h;->i:Ldj/i;

    iput-object v6, v0, Ldj/h;->k:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p1, v0, Ldj/h;->l:Ljava/util/Collection;

    iput-object v2, v0, Ldj/h;->m:Ljava/util/Iterator;

    iput-object p1, v0, Ldj/h;->n:Ljava/util/Collection;

    iput-object v5, v0, Ldj/h;->o:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iput v3, v0, Ldj/h;->h:I

    check-cast v7, Lui/h;

    invoke-virtual {v7, p2, v0}, Lui/h;->b(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_4

    return-object v1

    :cond_4
    move-object v7, p0

    move-object p0, v5

    move-object v5, p1

    :goto_2
    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lui/i;

    move-object v9, p0

    check-cast v9, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;

    iget-object v10, v7, Ldj/i;->h:Ldj/y;

    iget-object v10, v10, Ldj/y;->l:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-virtual {v10, v8}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object v8

    invoke-virtual {v9, v8}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;->addItem(Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;)V

    goto :goto_3

    :cond_5
    move-object p2, p0

    move-object p0, v7

    goto :goto_4

    :cond_6
    move-object p2, v5

    move-object v5, p1

    :goto_4
    invoke-interface {p1, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object p1, v5

    goto :goto_1

    :cond_7
    check-cast p1, Ljava/util/List;

    const/4 p0, 0x0

    iput-object p0, v0, Ldj/h;->i:Ldj/i;

    iput-object p0, v0, Ldj/h;->k:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p0, v0, Ldj/h;->l:Ljava/util/Collection;

    iput-object p0, v0, Ldj/h;->m:Ljava/util/Iterator;

    iput-object p0, v0, Ldj/h;->n:Ljava/util/Collection;

    iput-object p0, v0, Ldj/h;->o:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iput v4, v0, Ldj/h;->h:I

    invoke-interface {v6, p1, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_8

    return-object v1

    :cond_8
    :goto_5
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
