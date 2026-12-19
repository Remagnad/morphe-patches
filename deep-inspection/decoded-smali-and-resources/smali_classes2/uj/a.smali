.class public final Luj/a;
.super Landroidx/recyclerview/widget/l0;
.source "SourceFile"


# instance fields
.field public final j:Ltj/d;

.field public final k:I

.field public final l:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ltj/d;)V
    .locals 2

    invoke-direct {p0}, Landroidx/recyclerview/widget/l0;-><init>()V

    iput-object p2, p0, Luj/a;->j:Ltj/d;

    iput-object p1, p0, Luj/a;->l:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0709cc

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-double p1, p1

    const-wide/high16 v0, 0x3ff8000000000000L    # 1.5

    mul-double/2addr p1, v0

    double-to-int p1, p1

    iput p1, p0, Luj/a;->k:I

    return-void
.end method


# virtual methods
.method public final b(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;)I
    .locals 0

    const p0, 0x300030

    return p0
.end method

.method public final g(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;FFIZ)V
    .locals 8

    iget-object v0, p0, Luj/a;->l:Landroid/content/Context;

    invoke-static {v0}, Lhk/y;->m(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-virtual {p3}, Landroidx/recyclerview/widget/t2;->getBindingAdapterPosition()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {p2, v2}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v2

    invoke-virtual {p3}, Landroidx/recyclerview/widget/t2;->getBindingAdapterPosition()I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {p2, v3}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v0

    const/4 v3, 0x0

    cmpg-float v4, p4, v3

    const/4 v5, 0x0

    if-gez v4, :cond_1

    move v4, v1

    goto :goto_1

    :cond_1
    move v4, v5

    :goto_1
    cmpl-float v3, p4, v3

    if-lez v3, :cond_2

    move v3, v1

    goto :goto_2

    :cond_2
    move v3, v5

    :goto_2
    if-eqz v4, :cond_3

    if-eqz v2, :cond_5

    :cond_3
    if-eqz v3, :cond_4

    if-nez v0, :cond_4

    goto :goto_3

    :cond_4
    move v1, v5

    :cond_5
    :goto_3
    if-eqz v1, :cond_7

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Luj/a;->k:I

    int-to-float v2, v1

    cmpl-float v0, v0, v2

    if-lez v0, :cond_7

    if-eqz v4, :cond_6

    neg-int p4, v1

    int-to-float p4, p4

    goto :goto_4

    :cond_6
    int-to-float p4, v1

    :cond_7
    :goto_4
    move v4, p4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-super/range {v0 .. v7}, Landroidx/recyclerview/widget/l0;->g(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;FFIZ)V

    return-void
.end method

.method public final i(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;Landroidx/recyclerview/widget/t2;)V
    .locals 0

    iget-object p0, p0, Luj/a;->j:Ltj/d;

    if-eqz p0, :cond_0

    invoke-virtual {p2}, Landroidx/recyclerview/widget/t2;->getAdapterPosition()I

    move-result p1

    invoke-virtual {p3}, Landroidx/recyclerview/widget/t2;->getAdapterPosition()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ltj/d;->a(II)V

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->notifyItemMoved(II)V

    :cond_0
    return-void
.end method

.method public final j(Landroidx/recyclerview/widget/t2;I)V
    .locals 2

    iget-object p0, p0, Luj/a;->j:Ltj/d;

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_2

    const/4 p0, 0x2

    if-eq p2, p0, :cond_1

    goto :goto_1

    :cond_1
    instance-of p0, p1, Ltj/e;

    if-eqz p0, :cond_5

    check-cast p1, Ltj/e;

    iget-object p0, p1, Ltj/e;->j:Landroid/view/View;

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p1, Ltj/e;->k:Landroid/view/View;

    invoke-virtual {p0, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_2
    iget-object p1, p0, Ltj/d;->l:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ltj/e;

    if-eqz p2, :cond_3

    iget-object v0, p2, Ltj/e;->j:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p2, Ltj/e;->k:Landroid/view/View;

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_4
    iget-object p0, p0, Ltj/d;->j:Ltj/c;

    check-cast p0, Lqj/l;

    iget-object p0, p0, Lqj/l;->a:Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->i:Lf/l;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "EG_112"

    const-string p2, "EG_1151"

    invoke-static {p0, p1, p2}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_1
    return-void
.end method

.method public final k(Landroidx/recyclerview/widget/t2;)V
    .locals 0

    return-void
.end method
