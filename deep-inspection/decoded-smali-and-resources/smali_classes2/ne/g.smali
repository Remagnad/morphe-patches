.class public final Lne/g;
.super Lne/a;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final j:Ljava/lang/String;

.field public final k:Lmm/j;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lne/a;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    const-string v0, "StackSnapScrollHelper"

    iput-object v0, p0, Lne/g;->j:Ljava/lang/String;

    new-instance v0, Lne/b;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lne/b;-><init>(Landroidx/recyclerview/widget/RecyclerView;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lne/g;->k:Lmm/j;

    iget-object p0, p0, Lne/a;->i:Lc6/a;

    iget-object p1, p0, Lc6/a;->c:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Lne/f;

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
.method public final a()V
    .locals 2

    iget-object v0, p0, Lne/a;->i:Lc6/a;

    invoke-virtual {v0}, Lc6/a;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, v0, Lc6/a;->c:Ljava/lang/Object;

    check-cast v0, Lne/f;

    iget v0, v0, Lne/f;->b:I

    iget-object p0, p0, Lne/a;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollOffset()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    :cond_0
    return-void
.end method

.method public final b(II)Z
    .locals 14

    move-object v0, p0

    iget-object v1, v0, Lne/a;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    const-string v1, "return false : childCount 0"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v3

    :cond_0
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollOffset()I

    move-result v2

    iget-object v4, v0, Lne/g;->k:Lmm/j;

    invoke-virtual {v4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getTaskViewCoordinate()Landroid/graphics/RectF;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Landroidx/recyclerview/widget/x1;->D()I

    move-result v5

    goto :goto_0

    :cond_1
    move v5, v3

    :goto_0
    if-nez v4, :cond_2

    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    add-int/lit8 v6, v5, -0x1

    int-to-float v6, v6

    int-to-float v2, v2

    int-to-float v7, v4

    div-float/2addr v2, v7

    sub-float v2, v6, v2

    :goto_1
    move v9, p1

    int-to-float v6, v9

    sget-object v7, Lre/b;->f:Lre/b;

    if-eqz v7, :cond_4

    iget v7, v7, Lre/b;->a:F

    div-float/2addr v6, v7

    float-to-int v6, v6

    invoke-virtual {p0, v2, v6}, Lne/g;->c(FI)I

    move-result v2

    add-int/lit8 v6, v5, -0x1

    sub-int/2addr v6, v2

    mul-int/2addr v6, v4

    const/4 v2, 0x1

    sub-int/2addr v5, v2

    mul-int v11, v5, v4

    invoke-static {v6, v3, v11}, Lk9/c;->k(III)I

    move-result v4

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollOffset()I

    move-result v7

    const/4 v8, 0x0

    const/4 v12, 0x0

    iget-object v0, v0, Lne/a;->i:Lc6/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v13, Lxd/z;

    invoke-direct {v13, v2}, Lxd/z;-><init>(I)V

    move-object v6, v0

    move v9, p1

    move/from16 v10, p2

    invoke-virtual/range {v6 .. v13}, Lc6/a;->b(IIIIIILjava/lang/Runnable;)V

    iget-object v0, v0, Lc6/a;->c:Ljava/lang/Object;

    check-cast v0, Lne/f;

    iput v4, v0, Lne/f;->c:I

    iget v5, v0, Lne/f;->n:I

    const/4 v6, 0x3

    if-ne v5, v6, :cond_3

    iget-object v5, v0, Lne/f;->v:Landroidx/dynamicanimation/animation/q;

    if-eqz v5, :cond_3

    int-to-float v4, v4

    invoke-virtual {v5, v4}, Landroidx/dynamicanimation/animation/q;->k(F)V

    :cond_3
    iget v4, v0, Lne/f;->c:I

    iget v5, v0, Lne/f;->a:I

    sub-int/2addr v4, v5

    iput v4, v0, Lne/f;->j:I

    iput-boolean v3, v0, Lne/f;->k:Z

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    return v2

    :cond_4
    const-string v0, "instance"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public final c(FI)I
    .locals 1

    invoke-static {p1}, Ltm/a;->m0(F)I

    move-result p0

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/16 v0, 0x3e8

    if-ge p1, v0, :cond_0

    return p0

    :cond_0
    if-lez p2, :cond_1

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    sub-int/2addr p1, v0

    div-int/lit16 p1, p1, 0x8fc

    goto :goto_0

    :cond_1
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    sub-int/2addr p1, v0

    div-int/lit16 p1, p1, 0xa28

    :goto_0
    add-int/lit8 p1, p1, 0x1

    if-lez p2, :cond_2

    neg-int p1, p1

    :cond_2
    add-int/2addr p0, p1

    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lne/g;->j:Ljava/lang/String;

    return-object p0
.end method
