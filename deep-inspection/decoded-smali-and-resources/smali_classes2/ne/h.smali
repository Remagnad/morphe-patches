.class public final Lne/h;
.super Lne/a;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lne/a;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    const-string p1, "VerticalSnapScrollHelper"

    iput-object p1, p0, Lne/h;->j:Ljava/lang/String;

    iget-object p0, p0, Lne/a;->i:Lc6/a;

    iget-object p1, p0, Lc6/a;->c:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Lne/f;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lne/f;->w:Z

    iget-object p0, p0, Lc6/a;->d:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Lne/f;

    iput-boolean v1, v0, Lne/f;->w:Z

    check-cast p1, Lne/f;

    iput-boolean v1, p1, Lne/f;->x:Z

    check-cast p0, Lne/f;

    iput-boolean v1, p0, Lne/f;->x:Z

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
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f070b48

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollOffset()I

    move-result v6

    int-to-float v1, p2

    sget-object v4, Lre/b;->f:Lre/b;

    const/4 v5, 0x0

    if-eqz v4, :cond_4

    iget v4, v4, Lre/b;->a:F

    div-float/2addr v1, v4

    float-to-int v1, v1

    int-to-float v4, v6

    int-to-float v7, v3

    div-float/2addr v4, v7

    invoke-virtual {p0, v4, v1}, Lne/a;->c(FI)I

    move-result v1

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollRange()I

    move-result v4

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollExtent()I

    move-result v7

    sub-int/2addr v4, v7

    iget-object v7, p0, Lne/a;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->f()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    if-eqz v5, :cond_2

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v7, v5, -0x1

    invoke-static {v1, v2, v7}, Lk9/c;->k(III)I

    move-result v1

    mul-int/2addr v1, v3

    invoke-static {v1, v2, v4}, Lk9/c;->k(III)I

    move-result v1

    iget-object v4, p0, Lne/a;->i:Lc6/a;

    const/4 v7, 0x0

    const/4 v9, 0x0

    mul-int v10, v3, v5

    const/4 v11, 0x0

    move v5, v7

    move v7, p1

    move v8, p2

    invoke-virtual/range {v4 .. v11}, Lc6/a;->b(IIIIIILjava/lang/Runnable;)V

    iget-object p0, p0, Lne/a;->i:Lc6/a;

    iget-object p0, p0, Lc6/a;->d:Ljava/lang/Object;

    check-cast p0, Lne/f;

    iput v1, p0, Lne/f;->c:I

    iget p1, p0, Lne/f;->n:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_1

    iget-object p1, p0, Lne/f;->v:Landroidx/dynamicanimation/animation/q;

    if-eqz p1, :cond_1

    int-to-float p2, v1

    invoke-virtual {p1, p2}, Landroidx/dynamicanimation/animation/q;->k(F)V

    :cond_1
    iget p1, p0, Lne/f;->c:I

    iget p2, p0, Lne/f;->a:I

    sub-int/2addr p1, p2

    iput p1, p0, Lne/f;->j:I

    iput-boolean v2, p0, Lne/f;->k:Z

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_4
    const-string p0, "instance"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lne/h;->j:Ljava/lang/String;

    return-object p0
.end method
