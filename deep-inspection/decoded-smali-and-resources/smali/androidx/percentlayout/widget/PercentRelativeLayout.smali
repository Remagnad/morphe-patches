.class public Landroidx/percentlayout/widget/PercentRelativeLayout;
.super Landroid/widget/RelativeLayout;
.source "SourceFile"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field public final e:Lj4/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Lj4/c;

    invoke-direct {p1, p0}, Lj4/c;-><init>(Landroid/view/ViewGroup;)V

    iput-object p1, p0, Landroidx/percentlayout/widget/PercentRelativeLayout;->e:Lj4/c;

    return-void
.end method


# virtual methods
.method public final generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    new-instance p0, Lr1/d;

    invoke-direct {p0}, Lr1/d;-><init>()V

    return-object p0
.end method

.method public final generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 1
    new-instance v0, Lr1/d;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lr1/d;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method public final generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/RelativeLayout$LayoutParams;
    .locals 1

    .line 2
    new-instance v0, Lr1/d;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lr1/d;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method public final onLayout(ZIIII)V
    .locals 1

    invoke-super/range {p0 .. p5}, Landroid/widget/RelativeLayout;->onLayout(ZIIII)V

    iget-object p0, p0, Landroidx/percentlayout/widget/PercentRelativeLayout;->e:Lj4/c;

    iget-object p1, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    const/4 p2, 0x0

    move p3, p2

    :goto_0
    if-ge p3, p1, :cond_7

    iget-object p4, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p4, Landroid/view/ViewGroup;

    invoke-virtual {p4, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p4

    invoke-virtual {p4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    instance-of p5, p4, Lr1/b;

    if-eqz p5, :cond_6

    move-object p5, p4

    check-cast p5, Lr1/b;

    check-cast p5, Lr1/d;

    iget-object v0, p5, Lr1/d;->e:Lr1/a;

    if-nez v0, :cond_0

    new-instance v0, Lr1/a;

    invoke-direct {v0}, Lr1/a;-><init>()V

    iput-object v0, p5, Lr1/d;->e:Lr1/a;

    :cond_0
    iget-object p5, p5, Lr1/d;->e:Lr1/a;

    if-eqz p5, :cond_6

    instance-of v0, p4, Landroid/view/ViewGroup$MarginLayoutParams;

    iget-object p5, p5, Lr1/a;->j:Lr1/c;

    if-eqz v0, :cond_3

    check-cast p4, Landroid/view/ViewGroup$MarginLayoutParams;

    iget-boolean v0, p5, Lr1/c;->b:Z

    if-nez v0, :cond_1

    iget v0, p5, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iput v0, p4, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_1
    iget-boolean v0, p5, Lr1/c;->a:Z

    if-nez v0, :cond_2

    iget v0, p5, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput v0, p4, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_2
    iput-boolean p2, p5, Lr1/c;->b:Z

    iput-boolean p2, p5, Lr1/c;->a:Z

    iget v0, p5, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v0, p4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v0, p5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput v0, p4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v0, p5, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iput v0, p4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget v0, p5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iput v0, p4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-static {p5}, Ly0/j;->c(Landroid/view/ViewGroup$MarginLayoutParams;)I

    move-result v0

    invoke-static {p4, v0}, Ly0/j;->h(Landroid/view/ViewGroup$MarginLayoutParams;I)V

    invoke-static {p5}, Ly0/j;->b(Landroid/view/ViewGroup$MarginLayoutParams;)I

    move-result p5

    invoke-static {p4, p5}, Ly0/j;->g(Landroid/view/ViewGroup$MarginLayoutParams;I)V

    goto :goto_1

    :cond_3
    iget-boolean v0, p5, Lr1/c;->b:Z

    if-nez v0, :cond_4

    iget v0, p5, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iput v0, p4, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_4
    iget-boolean v0, p5, Lr1/c;->a:Z

    if-nez v0, :cond_5

    iget v0, p5, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput v0, p4, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_5
    iput-boolean p2, p5, Lr1/c;->b:Z

    iput-boolean p2, p5, Lr1/c;->a:Z

    :cond_6
    :goto_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_7
    return-void
.end method

.method public final onMeasure(II)V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/percentlayout/widget/PercentRelativeLayout;->e:Lj4/c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    iget-object v3, v1, Lj4/c;->h:Ljava/lang/Object;

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, v1, Lj4/c;->h:Ljava/lang/Object;

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    iget-object v4, v1, Lj4/c;->h:Ljava/lang/Object;

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    sub-int/2addr v3, v4

    iget-object v4, v1, Lj4/c;->h:Ljava/lang/Object;

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    iget-object v4, v1, Lj4/c;->h:Ljava/lang/Object;

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/4 v7, 0x1

    const/4 v8, 0x0

    if-ge v6, v4, :cond_9

    iget-object v9, v1, Lj4/c;->h:Ljava/lang/Object;

    check-cast v9, Landroid/view/ViewGroup;

    invoke-virtual {v9, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    instance-of v11, v10, Lr1/b;

    if-eqz v11, :cond_8

    move-object v11, v10

    check-cast v11, Lr1/b;

    check-cast v11, Lr1/d;

    iget-object v12, v11, Lr1/d;->e:Lr1/a;

    if-nez v12, :cond_0

    new-instance v12, Lr1/a;

    invoke-direct {v12}, Lr1/a;-><init>()V

    iput-object v12, v11, Lr1/d;->e:Lr1/a;

    :cond_0
    iget-object v11, v11, Lr1/d;->e:Lr1/a;

    if-eqz v11, :cond_8

    instance-of v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v12, :cond_7

    check-cast v10, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {v11, v10, v2, v3}, Lr1/a;->a(Landroid/view/ViewGroup$LayoutParams;II)V

    iget v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget-object v13, v11, Lr1/a;->j:Lr1/c;

    iput v12, v13, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput v12, v13, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iput v12, v13, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iput v12, v13, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-static {v10}, Ly0/j;->c(Landroid/view/ViewGroup$MarginLayoutParams;)I

    move-result v12

    invoke-static {v13, v12}, Ly0/j;->h(Landroid/view/ViewGroup$MarginLayoutParams;I)V

    invoke-static {v10}, Ly0/j;->b(Landroid/view/ViewGroup$MarginLayoutParams;)I

    move-result v12

    invoke-static {v13, v12}, Ly0/j;->g(Landroid/view/ViewGroup$MarginLayoutParams;I)V

    iget v12, v11, Lr1/a;->c:F

    cmpl-float v13, v12, v8

    if-ltz v13, :cond_1

    int-to-float v13, v2

    mul-float/2addr v13, v12

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v12

    iput v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    :cond_1
    iget v12, v11, Lr1/a;->d:F

    cmpl-float v13, v12, v8

    if-ltz v13, :cond_2

    int-to-float v13, v3

    mul-float/2addr v13, v12

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v12

    iput v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    :cond_2
    iget v12, v11, Lr1/a;->e:F

    cmpl-float v13, v12, v8

    if-ltz v13, :cond_3

    int-to-float v13, v2

    mul-float/2addr v13, v12

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v12

    iput v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    :cond_3
    iget v12, v11, Lr1/a;->f:F

    cmpl-float v13, v12, v8

    if-ltz v13, :cond_4

    int-to-float v13, v3

    mul-float/2addr v13, v12

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v12

    iput v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    :cond_4
    iget v12, v11, Lr1/a;->g:F

    cmpl-float v13, v12, v8

    if-ltz v13, :cond_5

    int-to-float v13, v2

    mul-float/2addr v13, v12

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v10, v12}, Ly0/j;->h(Landroid/view/ViewGroup$MarginLayoutParams;I)V

    move v12, v7

    goto :goto_1

    :cond_5
    move v12, v5

    :goto_1
    iget v11, v11, Lr1/a;->h:F

    cmpl-float v8, v11, v8

    if-ltz v8, :cond_6

    int-to-float v8, v2

    mul-float/2addr v8, v11

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v10, v8}, Ly0/j;->g(Landroid/view/ViewGroup$MarginLayoutParams;I)V

    goto :goto_2

    :cond_6
    move v7, v12

    :goto_2
    if-eqz v7, :cond_8

    sget-object v7, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v9}, Ly0/l0;->d(Landroid/view/View;)I

    move-result v7

    invoke-static {v10, v7}, Ly0/j;->e(Landroid/view/ViewGroup$MarginLayoutParams;I)V

    goto :goto_3

    :cond_7
    invoke-virtual {v11, v10, v2, v3}, Lr1/a;->a(Landroid/view/ViewGroup$LayoutParams;II)V

    :cond_8
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_9
    invoke-super/range {p0 .. p2}, Landroid/widget/RelativeLayout;->onMeasure(II)V

    iget-object v2, v1, Lj4/c;->h:Ljava/lang/Object;

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    move v3, v5

    move v4, v3

    :goto_4
    if-ge v3, v2, :cond_f

    iget-object v6, v1, Lj4/c;->h:Ljava/lang/Object;

    check-cast v6, Landroid/view/ViewGroup;

    invoke-virtual {v6, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    instance-of v10, v9, Lr1/b;

    if-eqz v10, :cond_e

    move-object v10, v9

    check-cast v10, Lr1/b;

    check-cast v10, Lr1/d;

    iget-object v11, v10, Lr1/d;->e:Lr1/a;

    if-nez v11, :cond_a

    new-instance v11, Lr1/a;

    invoke-direct {v11}, Lr1/a;-><init>()V

    iput-object v11, v10, Lr1/d;->e:Lr1/a;

    :cond_a
    iget-object v10, v10, Lr1/d;->e:Lr1/a;

    if-eqz v10, :cond_e

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredWidthAndState()I

    move-result v11

    const/high16 v12, -0x1000000

    and-int/2addr v11, v12

    const/high16 v13, 0x1000000

    const/4 v14, -0x2

    iget-object v15, v10, Lr1/a;->j:Lr1/c;

    if-ne v11, v13, :cond_b

    iget v11, v10, Lr1/a;->a:F

    cmpl-float v11, v11, v8

    if-ltz v11, :cond_b

    iget v11, v15, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    if-ne v11, v14, :cond_b

    move v11, v7

    goto :goto_5

    :cond_b
    move v11, v5

    :goto_5
    if-eqz v11, :cond_c

    iput v14, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    move v4, v7

    :cond_c
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeightAndState()I

    move-result v6

    and-int/2addr v6, v12

    if-ne v6, v13, :cond_d

    iget v6, v10, Lr1/a;->b:F

    cmpl-float v6, v6, v8

    if-ltz v6, :cond_d

    iget v6, v15, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    if-ne v6, v14, :cond_d

    move v6, v7

    goto :goto_6

    :cond_d
    move v6, v5

    :goto_6
    if-eqz v6, :cond_e

    iput v14, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    move v4, v7

    :cond_e
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_f
    if-eqz v4, :cond_10

    invoke-super/range {p0 .. p2}, Landroid/widget/RelativeLayout;->onMeasure(II)V

    :cond_10
    return-void
.end method
