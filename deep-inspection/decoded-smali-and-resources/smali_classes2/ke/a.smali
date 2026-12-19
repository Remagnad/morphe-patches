.class public final Lke/a;
.super Lke/d;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lke/d;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final f(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/p2;)V
    .locals 3

    const-string v0, "outRect"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parent"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p4

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroidx/recyclerview/widget/GridLayoutManager;

    iget v0, v0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p3

    invoke-static {p3, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p3}, Landroidx/recyclerview/widget/x1;->D()I

    move-result p3

    invoke-virtual {p2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p2, v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iget-object p0, p0, Lke/d;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    sub-int p2, p3, v0

    rem-int/2addr p3, v0

    add-int/2addr p3, p2

    if-lt p4, p3, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getPageSideMargin()I

    move-result p2

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getPageSpacing()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    :goto_1
    if-ge p4, v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getPageSideMargin()I

    move-result p0

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getPageSpacing()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    :goto_2
    if-eqz v1, :cond_3

    move p3, p0

    goto :goto_3

    :cond_3
    move p3, p2

    :goto_3
    if-eqz v1, :cond_4

    goto :goto_4

    :cond_4
    move p2, p0

    :goto_4
    invoke-virtual {p1, p3, v2, p2, v2}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method
