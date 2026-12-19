.class public final Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;
.super Landroidx/recyclerview/widget/GridLayoutManager;
.source "SourceFile"

# interfaces
.implements Lx1/a;


# instance fields
.field public final T:Ljava/lang/String;

.field public U:I

.field public final V:I

.field public final W:I

.field public X:Z

.field public Y:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(I)V

    const-string v1, "AutoFitGridLayoutManager"

    iput-object v1, p0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;->T:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07055d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    iput v1, p0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;->V:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f07057b

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;->W:I

    iput-boolean v0, p0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;->Y:Z

    return-void
.end method


# virtual methods
.method public final getLogTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;->T:Ljava/lang/String;

    return-object p0
.end method

.method public final j0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)V
    .locals 7

    iget-boolean v0, p0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;->X:Z

    if-nez v0, :cond_4

    iget v0, p0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;->U:I

    iget v1, p0, Landroidx/recyclerview/widget/x1;->t:I

    iget v2, p0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;->V:I

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;->Y:Z

    if-eqz v0, :cond_4

    if-lez v2, :cond_4

    :cond_0
    iget-object v0, p0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    sget-object v4, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Ly0/l0;->f(Landroid/view/View;)I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    sub-int/2addr v1, v0

    iget-object v0, p0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_2

    sget-object v4, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Ly0/l0;->e(Landroid/view/View;)I

    move-result v0

    goto :goto_1

    :cond_2
    move v0, v3

    :goto_1
    sub-int/2addr v1, v0

    iget v0, p0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;->W:I

    add-int v4, v1, v0

    add-int/2addr v2, v0

    div-int/2addr v4, v2

    const/4 v0, 0x1

    if-ge v0, v4, :cond_3

    goto :goto_2

    :cond_3
    move v4, v0

    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onLayoutChildren "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    const-string v5, " -> "

    const-string v6, ", availableWidth="

    invoke-static {v0, v2, v5, v4, v6}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lx1/b;->a(Lx1/a;Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Landroidx/recyclerview/widget/GridLayoutManager;->w1(I)V

    iput-boolean v3, p0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;->Y:Z

    iget v0, p0, Landroidx/recyclerview/widget/x1;->t:I

    iput v0, p0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;->U:I

    :cond_4
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/GridLayoutManager;->j0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)V

    return-void
.end method
