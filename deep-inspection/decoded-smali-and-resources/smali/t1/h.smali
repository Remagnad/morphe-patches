.class public final Lt1/h;
.super Landroidx/recyclerview/widget/k1;
.source "SourceFile"

# interfaces
.implements Landroid/widget/Filterable;


# instance fields
.field public final e:Lt1/c;

.field public final h:Ljava/util/ArrayList;

.field public final i:Ljava/util/ArrayList;

.field public final j:Lt1/g;


# direct methods
.method public constructor <init>(Lt1/c;)V
    .locals 2

    const-string v0, "wrappedAdapter"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    iput-object p1, p0, Lt1/h;->e:Lt1/c;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lt1/h;->h:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lt1/h;->i:Ljava/util/ArrayList;

    new-instance v0, Lt1/g;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lt1/g;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lt1/h;->j:Lt1/g;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/k1;->hasStableIds()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/k1;->setHasStableIds(Z)V

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget-object p0, p0, Lt1/h;->i:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public final b()I
    .locals 0

    iget-object p0, p0, Lt1/h;->h:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public final c(I)Lp2/h;
    .locals 2

    invoke-virtual {p0}, Lt1/h;->getItemCount()I

    move-result v0

    if-gt v0, p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Lt1/h;->getItemViewType(I)I

    move-result v0

    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_2

    const/16 v1, 0x3e9

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Lt1/h;->b()I

    move-result v0

    sub-int/2addr p1, v0

    iget-object p0, p0, Lt1/h;->e:Lt1/c;

    iget-object p0, p0, Lt1/c;->h:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lp2/h;

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lt1/h;->getItemCount()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Lt1/h;->a()I

    move-result v0

    add-int/2addr v0, p1

    iget-object p0, p0, Lt1/h;->i:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lp2/h;

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lt1/h;->h:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lp2/h;

    :goto_0
    return-object p0
.end method

.method public final d(Landroid/view/ViewGroup;I)Lv1/m;
    .locals 4

    const-string v0, "parent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0d011a

    const/4 v1, 0x0

    const/16 v2, 0x3e8

    const-string v3, "inflate(parent, R.layout.picker_app_frame)"

    if-eq p2, v2, :cond_1

    const/16 v2, 0x3e9

    if-eq p2, v2, :cond_0

    iget-object p0, p0, Lt1/h;->e:Lt1/c;

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    const-string p1, "wrappedAdapter.onCreateV\u2026wHolder(parent, viewType)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lv1/m;

    goto :goto_0

    :cond_0
    new-instance p0, Lv1/c;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lv1/c;-><init>(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    new-instance p0, Lv1/c;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lv1/c;-><init>(Landroid/view/View;)V

    :goto_0
    return-object p0
.end method

.method public final getFilter()Landroid/widget/Filter;
    .locals 0

    iget-object p0, p0, Lt1/h;->e:Lt1/c;

    invoke-virtual {p0}, Lt1/c;->getFilter()Landroid/widget/Filter;

    move-result-object p0

    return-object p0
.end method

.method public final getItemCount()I
    .locals 2

    iget-object v0, p0, Lt1/h;->e:Lt1/c;

    invoke-virtual {v0}, Lt1/c;->getItemCount()I

    move-result v0

    invoke-virtual {p0}, Lt1/h;->b()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0}, Lt1/h;->a()I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public final getItemId(I)J
    .locals 3

    invoke-virtual {p0}, Lt1/h;->getItemCount()I

    move-result v0

    if-gt v0, p1, :cond_0

    const-wide/16 p0, -0x1

    return-wide p0

    :cond_0
    invoke-virtual {p0, p1}, Lt1/h;->getItemViewType(I)I

    move-result v0

    const/16 v1, 0x3e8

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    const/16 v1, 0x3e9

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Lt1/h;->b()I

    move-result v0

    sub-int/2addr p1, v0

    iget-object p0, p0, Lt1/h;->e:Lt1/c;

    invoke-virtual {p0, p1}, Lt1/c;->getItemId(I)J

    move-result-wide p0

    return-wide p0

    :cond_1
    invoke-virtual {p0}, Lt1/h;->getItemCount()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Lt1/h;->a()I

    move-result v0

    add-int/2addr v0, p1

    iget-object p0, p0, Lt1/h;->i:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v2

    :cond_2
    iget-object p0, p0, Lt1/h;->h:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v2
.end method

.method public final getItemViewType(I)I
    .locals 3

    invoke-virtual {p0}, Lt1/h;->b()I

    move-result v0

    if-ge p1, v0, :cond_0

    const/16 p0, 0x3e8

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lt1/h;->getItemCount()I

    move-result v1

    invoke-virtual {p0}, Lt1/h;->a()I

    move-result v2

    sub-int/2addr v1, v2

    if-lt p1, v1, :cond_1

    const/16 p0, 0x3e9

    goto :goto_0

    :cond_1
    sub-int/2addr p1, v0

    iget-object p0, p0, Lt1/h;->e:Lt1/c;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/k1;->getItemViewType(I)I

    move-result p0

    :goto_0
    return p0
.end method

.method public final onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const-string v0, "recyclerView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lt1/h;->j:Lt1/g;

    iget-object p0, p0, Lt1/h;->e:Lt1/c;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/k1;->registerAdapterDataObserver(Landroidx/recyclerview/widget/m1;)V

    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 4

    .line 1
    check-cast p1, Lv1/m;

    const-string v0, "holder"

    .line 2
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-virtual {p0, p2}, Lt1/h;->getItemViewType(I)I

    move-result v0

    const/16 v1, 0x3e8

    const/4 v2, 0x0

    const-string v3, "null cannot be cast to non-null type android.view.ViewGroup"

    if-eq v0, v1, :cond_1

    const/16 v1, 0x3e9

    if-eq v0, v1, :cond_0

    .line 4
    invoke-virtual {p0}, Lt1/h;->b()I

    move-result v0

    sub-int/2addr p2, v0

    .line 5
    iget-object p0, p0, Lt1/h;->e:Lt1/c;

    invoke-virtual {p0, p1, p2}, Lt1/c;->d(Lv1/m;I)V

    return-void

    .line 6
    :cond_0
    invoke-virtual {p0}, Lt1/h;->getItemCount()I

    move-result v0

    sub-int/2addr p2, v0

    invoke-virtual {p0}, Lt1/h;->a()I

    move-result v0

    add-int/2addr v0, p2

    .line 7
    iget-object p1, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-static {p1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/ViewGroup;

    .line 8
    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 9
    iget-object p0, p0, Lt1/h;->i:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v2

    .line 10
    :cond_1
    iget-object p1, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-static {p1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/ViewGroup;

    .line 11
    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 12
    iget-object p0, p0, Lt1/h;->h:Ljava/util/ArrayList;

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v2
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;ILjava/util/List;)V
    .locals 3

    .line 13
    check-cast p1, Lv1/m;

    const-string v0, "holder"

    .line 14
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "payloads"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-interface {p3}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_2

    invoke-virtual {p0, p2}, Lt1/h;->getItemViewType(I)I

    move-result v0

    const/16 v2, 0x3e8

    if-eq v0, v2, :cond_1

    const/16 v2, 0x3e9

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    if-nez v1, :cond_2

    .line 16
    invoke-virtual {p0}, Lt1/h;->b()I

    move-result v0

    sub-int/2addr p2, v0

    iget-object p0, p0, Lt1/h;->e:Lt1/c;

    invoke-virtual {p0, p1, p2, p3}, Lt1/c;->e(Lv1/m;ILjava/util/List;)V

    goto :goto_1

    .line 17
    :cond_2
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/k1;->onBindViewHolder(Landroidx/recyclerview/widget/t2;ILjava/util/List;)V

    :goto_1
    return-void
.end method

.method public final bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lt1/h;->d(Landroid/view/ViewGroup;I)Lv1/m;

    move-result-object p0

    return-object p0
.end method

.method public final onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const-string v0, "recyclerView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/k1;->onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    iget-object p1, p0, Lt1/h;->j:Lt1/g;

    iget-object p0, p0, Lt1/h;->e:Lt1/c;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/k1;->unregisterAdapterDataObserver(Landroidx/recyclerview/widget/m1;)V

    return-void
.end method
