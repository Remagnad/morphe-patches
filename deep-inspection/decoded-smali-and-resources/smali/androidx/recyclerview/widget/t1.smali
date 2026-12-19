.class public abstract Landroidx/recyclerview/widget/t1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public e:Landroidx/recyclerview/widget/r1;

.field public final h:Ljava/util/ArrayList;

.field public i:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/recyclerview/widget/t1;->e:Landroidx/recyclerview/widget/r1;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroidx/recyclerview/widget/t1;->h:Ljava/util/ArrayList;

    iput-object v0, p0, Landroidx/recyclerview/widget/t1;->i:Landroid/view/View;

    return-void
.end method

.method public static b(Landroidx/recyclerview/widget/t2;)V
    .locals 2

    iget v0, p0, Landroidx/recyclerview/widget/t2;->mFlags:I

    and-int/lit8 v0, v0, 0xe

    invoke-virtual {p0}, Landroidx/recyclerview/widget/t2;->isInvalid()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    and-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/t2;->getOldPosition()I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/t2;->getAbsoluteAdapterPosition()I

    :cond_1
    return-void
.end method


# virtual methods
.method public abstract a(Landroidx/recyclerview/widget/t2;Landroidx/recyclerview/widget/t2;Landroidx/recyclerview/widget/s1;Landroidx/recyclerview/widget/s1;)Z
.end method

.method public abstract c(Landroidx/recyclerview/widget/t2;Ljava/util/List;)Z
.end method

.method public final d(Landroidx/recyclerview/widget/t2;)V
    .locals 4

    iget-object p0, p0, Landroidx/recyclerview/widget/t1;->e:Landroidx/recyclerview/widget/r1;

    if-eqz p0, :cond_3

    check-cast p0, Landroidx/recyclerview/widget/c1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/t2;->setIsRecyclable(Z)V

    iget-object v0, p1, Landroidx/recyclerview/widget/t2;->mShadowedHolder:Landroidx/recyclerview/widget/t2;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p1, Landroidx/recyclerview/widget/t2;->mShadowingHolder:Landroidx/recyclerview/widget/t2;

    if-nez v0, :cond_0

    iput-object v1, p1, Landroidx/recyclerview/widget/t2;->mShadowedHolder:Landroidx/recyclerview/widget/t2;

    :cond_0
    iput-object v1, p1, Landroidx/recyclerview/widget/t2;->mShadowingHolder:Landroidx/recyclerview/widget/t2;

    iget-object p0, p0, Landroidx/recyclerview/widget/c1;->a:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/u1;

    instance-of v3, v1, Landroidx/recyclerview/widget/n0;

    if-eqz v3, :cond_1

    check-cast v1, Landroidx/recyclerview/widget/n0;

    invoke-virtual {v1, p1, v2}, Landroidx/recyclerview/widget/n0;->n(Landroidx/recyclerview/widget/t2;Z)V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Landroidx/recyclerview/widget/t2;->shouldBeKeptAsChild()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->removeAnimatingView(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroidx/recyclerview/widget/t2;->isTmpDetached()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p1, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p0, p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->removeDetachedView(Landroid/view/View;Z)V

    :cond_3
    return-void
.end method

.method public final e()V
    .locals 1

    iget-object p0, p0, Landroidx/recyclerview/widget/t1;->h:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_0

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public abstract f(Landroidx/recyclerview/widget/t2;)V
.end method

.method public abstract g()V
.end method

.method public abstract h()V
.end method

.method public abstract i()J
.end method

.method public abstract j()Z
.end method

.method public abstract k()V
.end method
