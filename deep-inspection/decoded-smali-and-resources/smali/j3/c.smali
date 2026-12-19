.class public final Lj3/c;
.super Ltm/a;
.source "SourceFile"


# instance fields
.field public final synthetic s:Lj3/h;


# direct methods
.method public constructor <init>(Lj3/h;)V
    .locals 0

    iput-object p1, p0, Lj3/c;->s:Lj3/h;

    invoke-direct {p0}, Ltm/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final P(Landroid/view/View;)I
    .locals 0

    iget-object p0, p0, Lj3/c;->s:Lj3/h;

    iget p0, p0, Lj3/h;->p:I

    return p0
.end method

.method public final d0(I)V
    .locals 1

    iget-object p0, p0, Lj3/c;->s:Lj3/h;

    iget-object v0, p0, Lj3/h;->v:Landroidx/customview/widget/g;

    iget-object p0, p0, Lj3/h;->m:Landroid/view/View;

    invoke-virtual {v0, p1, p0}, Landroidx/customview/widget/g;->c(ILandroid/view/View;)V

    return-void
.end method

.method public final e0(ILandroid/view/View;)V
    .locals 4

    iget-object p0, p0, Lj3/c;->s:Lj3/h;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    const/4 p2, 0x0

    move v0, p2

    :goto_0
    if-ge v0, p1, :cond_1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_0

    invoke-virtual {v1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final f0(I)V
    .locals 3

    iget-object p0, p0, Lj3/c;->s:Lj3/h;

    iget-object p1, p0, Lj3/h;->v:Landroidx/customview/widget/g;

    iget p1, p1, Landroidx/customview/widget/g;->a:I

    if-nez p1, :cond_3

    const/4 p1, 0x0

    iput-boolean p1, p0, Lj3/h;->E:Z

    iget v0, p0, Lj3/h;->n:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    const/16 v2, 0x20

    if-nez v1, :cond_1

    iget-object v0, p0, Lj3/h;->m:Landroid/view/View;

    invoke-virtual {p0, v0}, Lj3/h;->k(Landroid/view/View;)V

    iget-object v0, p0, Lj3/h;->m:Landroid/view/View;

    iget v1, p0, Lj3/h;->n:F

    iput v1, p0, Lj3/h;->H:F

    iget-object v1, p0, Lj3/h;->u:Lj3/e;

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    check-cast v1, Ls2/u;

    invoke-virtual {v1, p1}, Landroidx/activity/k;->b(Z)V

    :cond_0
    invoke-virtual {p0, v2}, Landroid/view/View;->sendAccessibilityEvent(I)V

    iput-boolean p1, p0, Lj3/h;->w:Z

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lj3/h;->m:Landroid/view/View;

    iput v0, p0, Lj3/h;->H:F

    iget-object v0, p0, Lj3/h;->u:Lj3/e;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    check-cast v0, Ls2/u;

    invoke-virtual {v0, v1}, Landroidx/activity/k;->b(Z)V

    :cond_2
    invoke-virtual {p0, v2}, Landroid/view/View;->sendAccessibilityEvent(I)V

    iput-boolean v1, p0, Lj3/h;->w:Z

    :cond_3
    :goto_0
    return-void
.end method

.method public final g0(Landroid/view/View;III)V
    .locals 1

    iget-object p0, p0, Lj3/c;->s:Lj3/h;

    iget p1, p0, Lj3/h;->H:F

    const/4 p3, 0x0

    cmpl-float p3, p1, p3

    if-nez p3, :cond_0

    iget p3, p0, Lj3/h;->S:I

    if-lez p3, :cond_0

    iget p3, p0, Lj3/h;->n:F

    const v0, 0x3e4ccccd    # 0.2f

    cmpl-float p3, p3, v0

    if-lez p3, :cond_0

    if-gez p4, :cond_1

    return-void

    :cond_0
    const/high16 p3, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p3

    if-nez p1, :cond_1

    iget p1, p0, Lj3/h;->S:I

    if-gez p1, :cond_1

    iget p1, p0, Lj3/h;->n:F

    const p3, 0x3f4ccccd    # 0.8f

    cmpg-float p1, p1, p3

    if-gez p1, :cond_1

    if-lez p4, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0, p2}, Lj3/h;->f(I)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final h0(Landroid/view/View;FF)V
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    check-cast p3, Lj3/d;

    iget-object p0, p0, Lj3/c;->s:Lj3/h;

    invoke-virtual {p0}, Lj3/h;->d()Z

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    iget p3, p3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v0, p3

    cmpg-float p3, p2, v2

    if-ltz p3, :cond_0

    cmpl-float p2, p2, v2

    if-nez p2, :cond_1

    iget p2, p0, Lj3/h;->n:F

    cmpl-float p2, p2, v1

    if-lez p2, :cond_1

    :cond_0
    iget p2, p0, Lj3/h;->p:I

    add-int/2addr v0, p2

    :cond_1
    iget-object p2, p0, Lj3/h;->m:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p3

    sub-int/2addr p3, v0

    sub-int/2addr p3, p2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    iget p3, p3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr p3, v0

    cmpl-float p2, p2, v2

    if-gtz p2, :cond_3

    if-nez p2, :cond_4

    iget p2, p0, Lj3/h;->n:F

    cmpl-float p2, p2, v1

    if-lez p2, :cond_4

    :cond_3
    iget p2, p0, Lj3/h;->p:I

    add-int/2addr p3, p2

    :cond_4
    :goto_0
    iget-object p2, p0, Lj3/h;->v:Landroidx/customview/widget/g;

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    invoke-virtual {p2, p3, p1}, Landroidx/customview/widget/g;->s(II)Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final l(ILandroid/view/View;)I
    .locals 2

    iget-object p0, p0, Lj3/c;->s:Lj3/h;

    iget-object p2, p0, Lj3/h;->m:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Lj3/d;

    invoke-virtual {p0}, Lj3/h;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    iget p2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v1, p2

    iget-object p2, p0, Lj3/h;->m:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    add-int/2addr p2, v1

    sub-int/2addr v0, p2

    iget p0, p0, Lj3/h;->p:I

    sub-int p0, v0, p0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    iget p2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v0, p2

    iget p0, p0, Lj3/h;->p:I

    add-int/2addr p0, v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    :goto_0
    return p0
.end method

.method public final m(ILandroid/view/View;)I
    .locals 0

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p0

    return p0
.end method

.method public final t0(ILandroid/view/View;)Z
    .locals 0

    iget-object p0, p0, Lj3/c;->s:Lj3/h;

    iget-boolean p0, p0, Lj3/h;->q:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Lj3/d;

    iget-boolean p0, p0, Lj3/d;->b:Z

    return p0
.end method
