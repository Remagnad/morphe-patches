.class public final Lne/c;
.super Lne/a;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final j:Lum/c;

.field public final k:Ljava/lang/String;

.field public l:I

.field public m:I

.field public final n:Lmm/j;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;Lie/f0;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lne/a;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    iput-object p2, p0, Lne/c;->j:Lum/c;

    const-string p2, "ListSnapScrollHelper"

    iput-object p2, p0, Lne/c;->k:Ljava/lang/String;

    new-instance p2, Lne/b;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, Lne/b;-><init>(Landroidx/recyclerview/widget/RecyclerView;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lne/c;->n:Lmm/j;

    return-void
.end method


# virtual methods
.method public final b(II)Z
    .locals 12

    iget-object v0, p0, Lne/a;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const-string p1, "return false : childCount 0"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_0
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    iget-object v3, p0, Lne/c;->n:Lmm/j;

    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getPageSpacing()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollOffset()I

    move-result v5

    int-to-float v1, p1

    sget-object v4, Lre/b;->f:Lre/b;

    const/4 v6, 0x0

    if-eqz v4, :cond_5

    iget v4, v4, Lre/b;->a:F

    div-float/2addr v1, v4

    float-to-int v1, v1

    int-to-float v4, v5

    int-to-float v7, v3

    div-float/2addr v4, v7

    invoke-virtual {p0, v4, v1}, Lne/a;->c(FI)I

    move-result v1

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollRange()I

    move-result v4

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollExtent()I

    move-result v7

    sub-int/2addr v4, v7

    iput p1, p0, Lne/c;->m:I

    mul-int v7, v1, v3

    if-gez p1, :cond_1

    goto :goto_0

    :cond_1
    mul-int/lit8 v8, v4, 0x2

    sub-int/2addr v7, v8

    :goto_0
    add-int/2addr v7, v5

    iput v7, p0, Lne/c;->l:I

    iget-object v7, p0, Lne/a;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->f()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    if-eqz v6, :cond_3

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v7, v6, -0x1

    invoke-static {v1, v2, v7}, Lk9/c;->k(III)I

    move-result v1

    mul-int/2addr v1, v3

    invoke-static {v1, v2, v4}, Lk9/c;->k(III)I

    move-result v1

    iget-object v4, p0, Lne/a;->i:Lc6/a;

    const/4 v7, 0x0

    mul-int v9, v6, v3

    const/4 v10, 0x0

    new-instance v11, Lcom/honeyspace/ui/common/widget/a;

    const/16 v3, 0xe

    invoke-direct {v11, v3, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    move v6, v7

    move v7, p1

    move v8, p2

    invoke-virtual/range {v4 .. v11}, Lc6/a;->b(IIIIIILjava/lang/Runnable;)V

    iget-object p0, p0, Lne/a;->i:Lc6/a;

    iget-object p0, p0, Lc6/a;->c:Ljava/lang/Object;

    check-cast p0, Lne/f;

    iput v1, p0, Lne/f;->c:I

    iget p1, p0, Lne/f;->n:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_2

    iget-object p1, p0, Lne/f;->v:Landroidx/dynamicanimation/animation/q;

    if-eqz p1, :cond_2

    int-to-float p2, v1

    invoke-virtual {p1, p2}, Landroidx/dynamicanimation/animation/q;->k(F)V

    :cond_2
    iget p1, p0, Lne/f;->c:I

    iget p2, p0, Lne/f;->a:I

    sub-int/2addr p1, p2

    iput p1, p0, Lne/f;->j:I

    iput-boolean v2, p0, Lne/f;->k:Z

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_3
    const/4 p0, 0x1

    return p0

    :cond_4
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_5
    const-string p0, "instance"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6
.end method

.method public final d()V
    .locals 4

    iget v0, p0, Lne/c;->m:I

    iget-object v1, p0, Lne/c;->j:Lum/c;

    iget-object v2, p0, Lne/a;->e:Landroidx/recyclerview/widget/RecyclerView;

    if-gez v0, :cond_0

    iget v0, p0, Lne/c;->l:I

    if-gez v0, :cond_0

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollOffset()I

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lne/c;->l:I

    mul-int/lit8 v0, v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lne/a;->e()V

    return-void

    :cond_0
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollRange()I

    move-result v0

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollExtent()I

    move-result v3

    sub-int/2addr v0, v3

    iget v3, p0, Lne/c;->m:I

    if-lez v3, :cond_1

    iget v3, p0, Lne/c;->l:I

    if-lez v3, :cond_1

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollOffset()I

    move-result v2

    if-ne v2, v0, :cond_1

    iget v0, p0, Lne/c;->l:I

    mul-int/lit8 v0, v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lne/a;->e()V

    :cond_1
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lne/c;->k:Ljava/lang/String;

    return-object p0
.end method
