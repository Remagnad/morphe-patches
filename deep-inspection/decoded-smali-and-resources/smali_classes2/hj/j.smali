.class public final Lhj/j;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lhj/z;

.field public final synthetic i:Lhj/m0;


# direct methods
.method public constructor <init>(Lhj/z;Lhj/m0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhj/j;->h:Lhj/z;

    iput-object p2, p0, Lhj/j;->i:Lhj/m0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lhj/j;

    iget-object v1, p0, Lhj/j;->h:Lhj/z;

    iget-object p0, p0, Lhj/j;->i:Lhj/m0;

    invoke-direct {v0, v1, p0, p2}, Lhj/j;-><init>(Lhj/z;Lhj/m0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lhj/j;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/util/List;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhj/j;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhj/j;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhj/j;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lhj/j;->e:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "createFavoriteAdapter update: favoriteItems = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lhj/j;->h:Lhj/z;

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, v1, Lhj/z;->z:Z

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    sget-object v3, Lmm/n;->a:Lmm/n;

    if-eqz v2, :cond_0

    return-object v3

    :cond_0
    iget-object v2, v1, Lhj/z;->t:Lhj/n0;

    iput-boolean v0, v2, Lhj/n0;->A:Z

    iget-boolean v2, v1, Lhj/z;->j:Z

    iget-object p0, p0, Lhj/j;->i:Lhj/m0;

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    iget v2, v1, Lhj/z;->v:I

    iget-object v5, v1, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    iget-object v5, v5, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->y:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    if-eq v2, v5, :cond_4

    iget-object v2, v1, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    iget-object v2, v2, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->y:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iput v2, v1, Lhj/z;->v:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "update: girdSpan="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Landroidx/recyclerview/widget/w0;->b(Ljava/util/List;)V

    iget-object v2, v1, Lhj/z;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object v2

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v7}, Lcom/honeyspace/sdk/Honey;->getType()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->EDGE_FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/Honey;

    iget-object v6, v1, Lhj/z;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v6, v5}, Lcom/honeyspace/ui/common/entity/HoneyPot;->contains(Lcom/honeyspace/sdk/Honey;)Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, v1, Lhj/z;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v7, 0x2

    invoke-static {v6, v5, v0, v7, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    goto :goto_1

    :cond_4
    iget-object v0, v1, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->T:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, v1, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->T:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, v1, Lhj/z;->n:Lej/a;

    if-eqz v5, :cond_7

    iget-object v5, v5, Lej/a;->m:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    if-eqz v5, :cond_7

    invoke-static {v5}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v5

    invoke-virtual {v5}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_5
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v7, :cond_6

    check-cast v6, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    goto :goto_3

    :cond_6
    move-object v6, v4

    :goto_3
    if-eqz v6, :cond_5

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    invoke-static {v2}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/w0;->b(Ljava/util/List;)V

    iget-object p0, v1, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->e()I

    move-result p0

    sput p0, Lgi/k;->i:I

    iget-object p0, v1, Lhj/z;->l:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "FavoriteCount"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-nez p0, :cond_8

    goto :goto_5

    :cond_8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isEmpty()Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_9

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_a
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_5
    iget-boolean p0, v1, Lhj/z;->y:Z

    if-eqz p0, :cond_b

    iget-object p0, v1, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {v1}, Lhj/z;->g()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->y(Ljava/util/List;)V

    :cond_b
    return-object v3
.end method
