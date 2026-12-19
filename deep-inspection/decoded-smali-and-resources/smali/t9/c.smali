.class public final Lt9/c;
.super Landroidx/recyclerview/widget/u1;
.source "SourceFile"


# instance fields
.field public final a:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Landroidx/recyclerview/widget/u1;-><init>()V

    iput p1, p0, Lt9/c;->a:I

    return-void
.end method


# virtual methods
.method public final f(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/p2;)V
    .locals 4

    const-string v0, "outRect"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parent"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1, p2, p3, p4}, Landroidx/recyclerview/widget/u1;->f(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/p2;)V

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-static {p4}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070660

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    const v3, 0x7f07065f

    invoke-virtual {p4, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p4

    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p2

    iget p0, p0, Lt9/c;->a:I

    rem-int p3, p2, p0

    if-eqz v0, :cond_1

    mul-int v0, p3, p4

    div-int/2addr v0, p0

    iput v0, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr p3, v1

    mul-int/2addr p3, p4

    div-int/2addr p3, p0

    sub-int/2addr p4, p3

    iput p4, p1, Landroid/graphics/Rect;->left:I

    goto :goto_1

    :cond_1
    mul-int v0, p3, p4

    div-int/2addr v0, p0

    iput v0, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr p3, v1

    mul-int/2addr p3, p4

    div-int/2addr p3, p0

    sub-int/2addr p4, p3

    iput p4, p1, Landroid/graphics/Rect;->right:I

    :goto_1
    if-lt p2, p0, :cond_2

    iput v2, p1, Landroid/graphics/Rect;->top:I

    :cond_2
    return-void
.end method
