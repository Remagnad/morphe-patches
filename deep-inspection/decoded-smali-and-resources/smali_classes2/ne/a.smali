.class public abstract Lne/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final e:Landroidx/recyclerview/widget/RecyclerView;

.field public h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public final i:Lc6/a;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lne/a;->e:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Lc6/a;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Lc6/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lne/a;->i:Lc6/a;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 4

    iget-object v0, p0, Lne/a;->i:Lc6/a;

    invoke-virtual {v0}, Lc6/a;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lc6/a;->c:Ljava/lang/Object;

    check-cast v1, Lne/f;

    iget v1, v1, Lne/f;->b:I

    iget-object v0, v0, Lc6/a;->d:Ljava/lang/Object;

    check-cast v0, Lne/f;

    iget v0, v0, Lne/f;->b:I

    iget-object v2, p0, Lne/a;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollOffset()I

    move-result v3

    sub-int/2addr v1, v3

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollOffset()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-virtual {v2, v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    invoke-virtual {p0}, Lne/a;->d()V

    :cond_0
    return-void
.end method

.method public abstract b(II)Z
.end method

.method public c(FI)I
    .locals 1

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {p1}, Ltm/a;->m0(F)I

    move-result p0

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/16 v0, 0x708

    if-ge p1, v0, :cond_1

    return p0

    :cond_1
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    sub-int/2addr p1, v0

    div-int/lit16 p1, p1, 0x7d0

    add-int/lit8 p1, p1, 0x1

    if-lez p2, :cond_2

    goto :goto_0

    :cond_2
    neg-int p1, p1

    :goto_0
    add-int/2addr p0, p1

    return p0
.end method

.method public d()V
    .locals 0

    return-void
.end method

.method public final e()V
    .locals 3

    iget-object p0, p0, Lne/a;->i:Lc6/a;

    invoke-virtual {p0}, Lc6/a;->c()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lc6/a;->c:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lne/f;

    iget-object v1, v1, Lne/f;->v:Landroidx/dynamicanimation/animation/q;

    if-eqz v1, :cond_0

    iget-boolean v2, v1, Landroidx/dynamicanimation/animation/k;->f:Z

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroidx/dynamicanimation/animation/k;->c()V

    :cond_0
    iget-object p0, p0, Lc6/a;->d:Ljava/lang/Object;

    move-object v1, p0

    check-cast v1, Lne/f;

    iget-object v1, v1, Lne/f;->v:Landroidx/dynamicanimation/animation/q;

    if-eqz v1, :cond_1

    iget-boolean v2, v1, Landroidx/dynamicanimation/animation/k;->f:Z

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Landroidx/dynamicanimation/animation/k;->c()V

    :cond_1
    check-cast v0, Lne/f;

    check-cast p0, Lne/f;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lne/f;->k:Z

    iput-boolean v1, v0, Lne/f;->k:Z

    :cond_2
    return-void
.end method
