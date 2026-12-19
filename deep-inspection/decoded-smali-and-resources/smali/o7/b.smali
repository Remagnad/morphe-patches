.class public final Lo7/b;
.super Landroidx/recyclerview/widget/k1;
.source "SourceFile"


# instance fields
.field public final e:Landroidx/recyclerview/widget/k1;

.field public h:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/k1;)V
    .locals 2

    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    new-instance v0, Lt1/g;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Lt1/g;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lo7/b;->e:Landroidx/recyclerview/widget/k1;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/k1;->registerAdapterDataObserver(Landroidx/recyclerview/widget/m1;)V

    invoke-virtual {p1}, Landroidx/recyclerview/widget/k1;->hasStableIds()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/k1;->setHasStableIds(Z)V

    return-void
.end method


# virtual methods
.method public final getItemCount()I
    .locals 1

    iget-object v0, p0, Lo7/b;->e:Landroidx/recyclerview/widget/k1;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result v0

    iget-object p0, p0, Lo7/b;->h:Landroid/view/View;

    if-eqz p0, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    return v0
.end method

.method public final getItemId(I)J
    .locals 1

    iget-object v0, p0, Lo7/b;->h:Landroid/view/View;

    if-eqz v0, :cond_0

    add-int/lit8 p1, p1, -0x1

    :cond_0
    if-gez p1, :cond_1

    const-wide p0, 0x7fffffffffffffffL

    return-wide p0

    :cond_1
    iget-object p0, p0, Lo7/b;->e:Landroidx/recyclerview/widget/k1;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/k1;->getItemId(I)J

    move-result-wide p0

    return-wide p0
.end method

.method public final getItemViewType(I)I
    .locals 1

    iget-object v0, p0, Lo7/b;->h:Landroid/view/View;

    if-eqz v0, :cond_0

    add-int/lit8 p1, p1, -0x1

    :cond_0
    if-gez p1, :cond_1

    const p0, 0x7fffffff

    return p0

    :cond_1
    iget-object p0, p0, Lo7/b;->e:Landroidx/recyclerview/widget/k1;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/k1;->getItemViewType(I)I

    move-result p0

    return p0
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 2

    iget-object v0, p0, Lo7/b;->h:Landroid/view/View;

    if-eqz v0, :cond_0

    add-int/lit8 p2, p2, -0x1

    :cond_0
    instance-of v1, p1, Lo7/c;

    if-eqz v1, :cond_3

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lo7/b;->h:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    iget-object v0, p0, Lo7/b;->h:Landroid/view/View;

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    iget-object p1, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    check-cast p1, Landroid/widget/FrameLayout;

    iget-object p0, p0, Lo7/b;->h:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "HeaderViewHolder cannot find mHeader"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    iget-object p0, p0, Lo7/b;->e:Landroidx/recyclerview/widget/k1;

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V

    :goto_0
    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 1

    const v0, 0x7fffffff

    if-ne p2, v0, :cond_0

    new-instance p0, Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 v0, -0x2

    invoke-direct {p1, p2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Lo7/c;

    invoke-direct {p1, p0}, Lo7/c;-><init>(Landroid/widget/FrameLayout;)V

    return-object p1

    :cond_0
    iget-object p0, p0, Lo7/b;->e:Landroidx/recyclerview/widget/k1;

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    return-object p0
.end method
