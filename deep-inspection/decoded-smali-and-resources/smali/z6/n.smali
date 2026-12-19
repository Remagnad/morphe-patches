.class public final Lz6/n;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/google/android/material/tabs/TabLayout;

.field public final b:Landroidx/viewpager2/widget/ViewPager2;

.field public final c:Lz6/k;

.field public d:Landroidx/recyclerview/widget/k1;

.field public e:Z


# direct methods
.method public constructor <init>(Lcom/google/android/material/tabs/TabLayout;Landroidx/viewpager2/widget/ViewPager2;Lz6/k;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz6/n;->a:Lcom/google/android/material/tabs/TabLayout;

    iput-object p2, p0, Lz6/n;->b:Landroidx/viewpager2/widget/ViewPager2;

    iput-object p3, p0, Lz6/n;->c:Lz6/k;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget-boolean v0, p0, Lz6/n;->e:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lz6/n;->b:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v0}, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v1

    iput-object v1, p0, Lz6/n;->d:Landroidx/recyclerview/widget/k1;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lz6/n;->e:Z

    new-instance v2, Lz6/l;

    iget-object v3, p0, Lz6/n;->a:Lcom/google/android/material/tabs/TabLayout;

    invoke-direct {v2, v3}, Lz6/l;-><init>(Lcom/google/android/material/tabs/TabLayout;)V

    iget-object v4, v0, Landroidx/viewpager2/widget/ViewPager2;->i:Lw3/g;

    iget-object v4, v4, Lw3/g;->b:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lz6/m;

    invoke-direct {v2, v0, v1}, Lz6/m;-><init>(Landroidx/viewpager2/widget/ViewPager2;Z)V

    invoke-virtual {v3, v2}, Lcom/google/android/material/tabs/TabLayout;->c(Lz6/d;)V

    new-instance v2, Lt1/g;

    invoke-direct {v2, v1, p0}, Lt1/g;-><init>(ILjava/lang/Object;)V

    iget-object v4, p0, Lz6/n;->d:Landroidx/recyclerview/widget/k1;

    invoke-virtual {v4, v2}, Landroidx/recyclerview/widget/k1;->registerAdapterDataObserver(Landroidx/recyclerview/widget/m1;)V

    invoke-virtual {p0}, Lz6/n;->b()V

    invoke-virtual {v0}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result p0

    const/4 v0, 0x0

    invoke-virtual {v3, p0, v0, v1, v1}, Lcom/google/android/material/tabs/TabLayout;->s(IFZZ)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "TabLayoutMediator attached before ViewPager2 has an adapter"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "TabLayoutMediator is already attached"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final b()V
    .locals 6

    iget-object v0, p0, Lz6/n;->a:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout;->o()V

    iget-object v1, p0, Lz6/n;->d:Landroidx/recyclerview/widget/k1;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout;->m()Lz6/g;

    move-result-object v4

    iget-object v5, p0, Lz6/n;->c:Lz6/k;

    invoke-interface {v5, v4, v3}, Lz6/k;->b(Lz6/g;I)V

    iget-object v5, v0, Lcom/google/android/material/tabs/TabLayout;->j:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v0, v4, v5, v2}, Lcom/google/android/material/tabs/TabLayout;->d(Lz6/g;IZ)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    if-lez v1, :cond_1

    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout;->getTabCount()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    iget-object p0, p0, Lz6/n;->b:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {p0}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result p0

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I

    move-result v1

    if-eq p0, v1, :cond_1

    invoke-virtual {v0, p0}, Lcom/google/android/material/tabs/TabLayout;->l(I)Lz6/g;

    move-result-object p0

    invoke-virtual {v0, p0, v2}, Lcom/google/android/material/tabs/TabLayout;->q(Lz6/g;Z)V

    :cond_1
    return-void
.end method
