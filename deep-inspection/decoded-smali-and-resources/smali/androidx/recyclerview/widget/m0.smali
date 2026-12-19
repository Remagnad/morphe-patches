.class public final Landroidx/recyclerview/widget/m0;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "SourceFile"


# instance fields
.field public e:Z

.field public final synthetic h:Landroidx/recyclerview/widget/n0;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/n0;)V
    .locals 0

    iput-object p1, p0, Landroidx/recyclerview/widget/m0;->h:Landroidx/recyclerview/widget/n0;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/recyclerview/widget/m0;->e:Z

    return-void
.end method


# virtual methods
.method public final onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final onLongPress(Landroid/view/MotionEvent;)V
    .locals 9

    iget-boolean v0, p0, Landroidx/recyclerview/widget/m0;->e:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Landroidx/recyclerview/widget/m0;->h:Landroidx/recyclerview/widget/n0;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/n0;->o(Landroid/view/MotionEvent;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v1, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v1, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, p0, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    invoke-virtual {v2, v1, v0}, Landroidx/recyclerview/widget/l0;->b(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;)I

    move-result v3

    sget-object v4, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v1}, Ly0/l0;->d(Landroid/view/View;)I

    move-result v1

    const v4, 0x303030

    and-int v5, v3, v4

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    not-int v8, v5

    and-int/2addr v3, v8

    if-nez v1, :cond_2

    shr-int/lit8 v1, v5, 0x2

    goto :goto_0

    :cond_2
    shr-int/lit8 v1, v5, 0x1

    const v5, -0x303031

    and-int/2addr v5, v1

    or-int/2addr v3, v5

    and-int/2addr v1, v4

    shr-int/2addr v1, v6

    :goto_0
    or-int/2addr v3, v1

    :goto_1
    const/high16 v1, 0xff0000

    and-int/2addr v1, v3

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    move v1, v7

    goto :goto_2

    :cond_3
    move v1, v3

    :goto_2
    if-nez v1, :cond_4

    iget-object p1, v0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    iget-object p0, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    new-array v1, v7, [Ljava/lang/Object;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/t2;->getLayoutPosition()I

    move-result v0

    add-int/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v3

    const v0, 0x7f1300bf

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    return-void

    :cond_4
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iget v3, p0, Landroidx/recyclerview/widget/n0;->l:I

    if-ne v1, v3, :cond_5

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput v3, p0, Landroidx/recyclerview/widget/n0;->d:F

    iput p1, p0, Landroidx/recyclerview/widget/n0;->e:F

    const/4 p1, 0x0

    iput p1, p0, Landroidx/recyclerview/widget/n0;->i:F

    iput p1, p0, Landroidx/recyclerview/widget/n0;->h:F

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, v0, v6}, Landroidx/recyclerview/widget/n0;->t(Landroidx/recyclerview/widget/t2;I)V

    :cond_5
    return-void
.end method
