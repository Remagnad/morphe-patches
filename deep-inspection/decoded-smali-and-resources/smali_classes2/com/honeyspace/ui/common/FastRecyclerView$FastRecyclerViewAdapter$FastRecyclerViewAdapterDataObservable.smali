.class public final Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;
.super Landroid/database/Observable;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FastRecyclerViewAdapterDataObservable"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/database/Observable<",
        "Lcom/honeyspace/ui/common/FastRecyclerViewAdapterDataObserver;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/database/Observable;-><init>()V

    return-void
.end method


# virtual methods
.method public final notifyAddEmptyViewHolder(I)V
    .locals 1

    iget-object p0, p0, Landroid/database/Observable;->mObservers:Ljava/util/ArrayList;

    const-string v0, "mObservers"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lnm/m;->Q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/FastRecyclerViewAdapterDataObserver;

    invoke-interface {v0, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewAdapterDataObserver;->onEmptyViewHolderAdded(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final notifyChanged()V
    .locals 1

    iget-object p0, p0, Landroid/database/Observable;->mObservers:Ljava/util/ArrayList;

    const-string v0, "mObservers"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lnm/m;->Q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/FastRecyclerViewAdapterDataObserver;

    invoke-interface {v0}, Lcom/honeyspace/ui/common/FastRecyclerViewAdapterDataObserver;->onChanged()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final notifyPageInserted(I)V
    .locals 1

    iget-object p0, p0, Landroid/database/Observable;->mObservers:Ljava/util/ArrayList;

    const-string v0, "mObservers"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lnm/m;->Q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/FastRecyclerViewAdapterDataObserver;

    invoke-interface {v0, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewAdapterDataObserver;->onPageInserted(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final notifyRemoveViewHolder(I)V
    .locals 1

    iget-object p0, p0, Landroid/database/Observable;->mObservers:Ljava/util/ArrayList;

    const-string v0, "mObservers"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lnm/m;->Q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/FastRecyclerViewAdapterDataObserver;

    invoke-interface {v0, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewAdapterDataObserver;->onViewHolderRemoved(I)V

    goto :goto_0

    :cond_0
    return-void
.end method
