.class public final Lhj/t;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lhj/z;

.field public final synthetic b:Lhj/c0;

.field public final synthetic c:Lej/a;


# direct methods
.method public constructor <init>(Lhj/z;Lhj/c0;Lej/a;)V
    .locals 0

    iput-object p1, p0, Lhj/t;->a:Lhj/z;

    iput-object p2, p0, Lhj/t;->b:Lhj/c0;

    iput-object p3, p0, Lhj/t;->c:Lej/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(IILcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V
    .locals 8

    const-string v0, "onDropItem : "

    const-string v1, " -> "

    invoke-static {v0, p1, v1, p2}, Landroid/support/v4/media/e;->m(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lhj/t;->a:Lhj/z;

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v2, 0x1

    iget-object p0, p0, Lhj/t;->b:Lhj/c0;

    if-nez p3, :cond_0

    if-eq p1, p2, :cond_3

    iput-boolean v2, p0, Lhj/c0;->t:Z

    iget-object p0, v1, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->s:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Ljj/r;

    invoke-direct {v4, p0, p1, p2, v0}, Ljj/r;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;IILkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_1

    :cond_0
    iget-object p1, v1, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    const/16 v3, 0x16

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->e()I

    move-result p1

    if-gt v3, p1, :cond_1

    move p1, v2

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    return-void

    :cond_2
    iput-boolean v2, p0, Lhj/c0;->t:Z

    invoke-virtual {p3, p2}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setPosition(I)V

    iget-object p0, v1, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->s:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v4, 0x0

    new-instance v5, Ljj/o;

    invoke-direct {v5, p0, p3, v0}, Ljj/o;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-static {v1, p3}, Lhj/z;->b(Lhj/z;Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public final b(II)V
    .locals 5

    const-string v0, "onMoveItem : "

    const-string v1, " -> "

    invoke-static {v0, p1, v1, p2}, Landroid/support/v4/media/e;->m(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lhj/t;->a:Lhj/z;

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-ne p1, p2, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lhj/z;->t:Lhj/n0;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lhj/n0;->A:Z

    iget-object p0, p0, Lhj/z;->u:Lhj/m0;

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "moveItem : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object v1, v1, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    const-string v3, "currentList"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-le p1, p2, :cond_1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {v1, p2, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_0

    :cond_1
    if-ge p1, p2, :cond_2

    add-int/2addr p2, v2

    invoke-virtual {v1, p2, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_2
    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    if-ltz p2, :cond_3

    check-cast v2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v2, p2}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setPosition(I)V

    move p2, v3

    goto :goto_1

    :cond_3
    invoke-static {}, Luh/a;->k0()V

    throw v0

    :cond_4
    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/w0;->b(Ljava/util/List;)V

    return-void

    :cond_5
    const-string p0, "favoriteAdapter"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final c()V
    .locals 8

    const-string v0, "onRemoveDummyItem"

    iget-object v1, p0, Lhj/t;->a:Lhj/z;

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lhj/t;->c:Lej/a;

    iget-object p0, p0, Lej/a;->m:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    const-string v0, "favoriteLayout"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lhj/s;

    const/4 p0, 0x0

    invoke-direct {v5, v1, p0}, Lhj/s;-><init>(Lhj/z;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final d(IZ)V
    .locals 4

    const-string v0, "onRemoveItem : pos="

    invoke-static {v0, p1}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lhj/t;->a:Lhj/z;

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lhj/z;->t:Lhj/n0;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lhj/n0;->A:Z

    iget-object p0, p0, Lhj/z;->u:Lhj/m0;

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "removeItem : pos="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", includeEmpty="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object v1, v1, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    const-string v2, "currentList"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    if-eqz p2, :cond_0

    sget-object p1, Lof/f1;->C:Lof/f1;

    new-instance p2, Lbf/c;

    const/4 v2, 0x5

    invoke-direct {p2, v2, p1}, Lbf/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    :cond_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    if-ltz p2, :cond_1

    check-cast v2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v2, p2}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setPosition(I)V

    move p2, v3

    goto :goto_0

    :cond_1
    invoke-static {}, Luh/a;->k0()V

    throw v0

    :cond_2
    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/w0;->b(Ljava/util/List;)V

    return-void

    :cond_3
    const-string p0, "favoriteAdapter"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final e(IILcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V
    .locals 8

    const-string v0, "onUpdateFolder : "

    const-string v1, " -> "

    const-string v2, " item="

    invoke-static {v0, p1, v1, p2, v2}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lhj/t;->a:Lhj/z;

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->e()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->r(I)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->e()I

    move-result v3

    sub-int/2addr v3, v5

    invoke-virtual {v0, v3}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->r(I)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v5

    goto :goto_0

    :cond_0
    move v0, v4

    :goto_0
    iget-object v3, p0, Lhj/z;->t:Lhj/n0;

    xor-int/lit8 v6, v0, 0x1

    iput-boolean v6, v3, Lhj/n0;->A:Z

    iget-object v3, p0, Lhj/z;->u:Lhj/m0;

    const/4 v6, 0x0

    if-eqz v3, :cond_a

    const-string v7, "addItemToFolder : "

    invoke-static {v7, p1, v1, p2, v2}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v3, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object v1, v1, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    const-string v2, "currentList"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    if-nez v2, :cond_2

    :cond_1
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    :cond_2
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p2

    instance-of v7, p2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v7, :cond_3

    check-cast p2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    goto :goto_1

    :cond_3
    move-object p2, v6

    :goto_1
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v7

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v7, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    const/4 p2, -0x1

    if-eq p1, p2, :cond_5

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    add-int/lit8 v2, v4, 0x1

    if-ltz v4, :cond_6

    check-cast p2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {p2, v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setPosition(I)V

    move v4, v2

    goto :goto_2

    :cond_6
    invoke-static {}, Luh/a;->k0()V

    throw v6

    :cond_7
    invoke-virtual {v3, v1}, Landroidx/recyclerview/widget/w0;->b(Ljava/util/List;)V

    if-eqz p3, :cond_8

    invoke-static {p0, p3}, Lhj/z;->b(Lhj/z;Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    :cond_8
    iget-boolean p1, p0, Lhj/z;->j:Z

    if-nez p1, :cond_9

    if-eqz v0, :cond_9

    invoke-static {p0, v5}, Lhj/z;->e(Lhj/z;Z)V

    :cond_9
    return-void

    :cond_a
    const-string p0, "favoriteAdapter"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6
.end method
