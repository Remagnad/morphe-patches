.class public Landroidx/picker/widget/SeslAppPickerGridView;
.super Landroidx/picker/widget/u;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, p2, v0}, Landroidx/picker/widget/SeslAppPickerGridView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 2
    invoke-direct {p0, p1, p2}, Landroidx/picker/widget/u;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070557

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    .line 4
    div-int/lit8 p1, p1, 0x2

    const/4 p2, 0x0

    .line 5
    invoke-virtual {p0, p2, p1, p2, p1}, Landroid/view/View;->setPadding(IIII)V

    .line 6
    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    const/4 p1, 0x1

    .line 7
    iput p1, p0, Landroidx/picker/widget/u;->l:I

    .line 8
    invoke-virtual {p0}, Landroidx/picker/widget/u;->h()V

    return-void
.end method


# virtual methods
.method public final f()Lt1/c;
    .locals 1

    new-instance v0, Lt1/f;

    iget-object p0, p0, Landroidx/picker/widget/u;->h:Landroid/content/Context;

    invoke-direct {v0, p0}, Lt1/f;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/k1;->setHasStableIds(Z)V

    return-object v0
.end method

.method public final g()Landroidx/recyclerview/widget/x1;
    .locals 3

    new-instance v0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;

    iget-object v1, p0, Landroidx/picker/widget/u;->h:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroidx/picker/widget/c;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v0, v2}, Landroidx/picker/widget/c;-><init>(Landroidx/picker/widget/SeslAppPickerGridView;Landroidx/recyclerview/widget/GridLayoutManager;I)V

    iput-object v1, v0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    return-object v0
.end method

.method public getLogTag()Ljava/lang/String;
    .locals 0

    const-string p0, "SeslAppPickerGridView"

    return-object p0
.end method

.method public final i(ILt1/h;)V
    .locals 2

    :goto_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I

    move-result p1

    const/4 p2, 0x0

    if-lez p1, :cond_0

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecorationAt(I)V

    goto :goto_0

    :cond_0
    new-instance p1, Lc2/d;

    iget-object v0, p0, Landroidx/picker/widget/u;->h:Landroid/content/Context;

    iget v1, p0, Landroidx/picker/widget/u;->i:I

    invoke-direct {p1, v0, v1}, Lc2/d;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070557

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    new-instance v0, Lc2/a;

    invoke-direct {v0, p1, p2}, Lc2/a;-><init>(II)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    return-void
.end method

.method public setGridSpanCount(I)V
    .locals 5

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v0

    instance-of v1, v0, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v1, :cond_2

    move-object v1, v0

    check-cast v1, Landroidx/recyclerview/widget/GridLayoutManager;

    iget v2, v1, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    if-ne v2, p1, :cond_0

    return-void

    :cond_0
    instance-of v2, v0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    check-cast v0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "setSpanCount "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " -> "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lx1/b;->a(Lx1/a;Ljava/lang/String;)V

    iput-boolean v3, v0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;->X:Z

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/GridLayoutManager;->w1(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {v1, p1}, Landroidx/recyclerview/widget/GridLayoutManager;->w1(I)V

    :goto_0
    new-instance p1, Landroidx/picker/widget/c;

    invoke-direct {p1, p0, v1, v3}, Landroidx/picker/widget/c;-><init>(Landroidx/picker/widget/SeslAppPickerGridView;Landroidx/recyclerview/widget/GridLayoutManager;I)V

    iput-object p1, v1, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    iget-object p0, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    :cond_2
    return-void
.end method
