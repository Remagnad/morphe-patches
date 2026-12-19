.class public final Landroidx/recyclerview/widget/n0;
.super Landroidx/recyclerview/widget/u1;
.source "SourceFile"

# interfaces
.implements Landroidx/recyclerview/widget/z1;


# instance fields
.field public final A:Landroidx/recyclerview/widget/j0;

.field public B:Landroid/graphics/Rect;

.field public C:J

.field public final a:Ljava/util/ArrayList;

.field public final b:[F

.field public c:Landroidx/recyclerview/widget/t2;

.field public d:F

.field public e:F

.field public f:F

.field public g:F

.field public h:F

.field public i:F

.field public j:F

.field public k:F

.field public l:I

.field public final m:Landroidx/recyclerview/widget/l0;

.field public n:I

.field public o:I

.field public final p:Ljava/util/ArrayList;

.field public q:I

.field public r:Landroidx/recyclerview/widget/RecyclerView;

.field public final s:Landroidx/recyclerview/widget/y;

.field public t:Landroid/view/VelocityTracker;

.field public u:Ljava/util/ArrayList;

.field public v:Ljava/util/ArrayList;

.field public w:Landroid/view/View;

.field public x:I

.field public y:Lf/u0;

.field public z:Landroidx/recyclerview/widget/m0;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/l0;)V
    .locals 4

    invoke-direct {p0}, Landroidx/recyclerview/widget/u1;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/n0;->a:Ljava/util/ArrayList;

    const/4 v0, 0x2

    new-array v0, v0, [F

    iput-object v0, p0, Landroidx/recyclerview/widget/n0;->b:[F

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    const/4 v1, -0x1

    iput v1, p0, Landroidx/recyclerview/widget/n0;->l:I

    const/4 v2, 0x0

    iput v2, p0, Landroidx/recyclerview/widget/n0;->n:I

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Landroidx/recyclerview/widget/n0;->p:Ljava/util/ArrayList;

    new-instance v2, Landroidx/recyclerview/widget/y;

    const/4 v3, 0x1

    invoke-direct {v2, v3, p0}, Landroidx/recyclerview/widget/y;-><init>(ILjava/lang/Object;)V

    iput-object v2, p0, Landroidx/recyclerview/widget/n0;->s:Landroidx/recyclerview/widget/y;

    iput-object v0, p0, Landroidx/recyclerview/widget/n0;->w:Landroid/view/View;

    iput v1, p0, Landroidx/recyclerview/widget/n0;->x:I

    new-instance v0, Landroidx/recyclerview/widget/j0;

    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/j0;-><init>(Landroidx/recyclerview/widget/n0;)V

    iput-object v0, p0, Landroidx/recyclerview/widget/n0;->A:Landroidx/recyclerview/widget/j0;

    iput-object p1, p0, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    return-void
.end method

.method public static q(Landroid/view/View;FFFF)Z
    .locals 1

    cmpl-float v0, p1, p3

    if-ltz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr p3, v0

    cmpg-float p1, p1, p3

    if-gtz p1, :cond_0

    cmpl-float p1, p2, p4

    if-ltz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    int-to-float p0, p0

    add-float/2addr p4, p0

    cmpg-float p0, p2, p4

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public final b(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/n0;->s(Landroid/view/View;)V

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v1}, Landroidx/recyclerview/widget/n0;->t(Landroidx/recyclerview/widget/t2;I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1, v1}, Landroidx/recyclerview/widget/n0;->n(Landroidx/recyclerview/widget/t2;Z)V

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->a:Ljava/util/ArrayList;

    iget-object v1, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    iget-object p0, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p0, p1}, Landroidx/recyclerview/widget/l0;->a(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final c(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public final f(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/p2;)V
    .locals 0

    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    return-void
.end method

.method public final g(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    const/4 v1, -0x1

    iput v1, v0, Landroidx/recyclerview/widget/n0;->x:I

    iget-object v1, v0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, v0, Landroidx/recyclerview/widget/n0;->b:[F

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v3}, Landroidx/recyclerview/widget/n0;->p([FI)V

    aget v3, v1, v2

    const/4 v4, 0x1

    aget v1, v1, v4

    move v10, v1

    move v9, v3

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    move v9, v1

    move v10, v9

    :goto_0
    iget-object v11, v0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    iget-object v12, v0, Landroidx/recyclerview/widget/n0;->p:Ljava/util/ArrayList;

    iget v13, v0, Landroidx/recyclerview/widget/n0;->n:I

    iget-object v14, v0, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v15

    move v7, v2

    :goto_1
    if-ge v7, v15, :cond_3

    invoke-interface {v12, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/k0;

    iget v1, v0, Landroidx/recyclerview/widget/k0;->e:F

    iget v2, v0, Landroidx/recyclerview/widget/k0;->i:F

    cmpl-float v3, v1, v2

    iget-object v4, v0, Landroidx/recyclerview/widget/k0;->k:Landroidx/recyclerview/widget/t2;

    if-nez v3, :cond_1

    iget-object v1, v4, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTranslationX()F

    move-result v1

    iput v1, v0, Landroidx/recyclerview/widget/k0;->o:F

    goto :goto_2

    :cond_1
    iget v3, v0, Landroidx/recyclerview/widget/k0;->s:F

    invoke-static {v2, v1, v3, v1}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result v1

    iput v1, v0, Landroidx/recyclerview/widget/k0;->o:F

    :goto_2
    iget v1, v0, Landroidx/recyclerview/widget/k0;->h:F

    iget v2, v0, Landroidx/recyclerview/widget/k0;->j:F

    cmpl-float v3, v1, v2

    if-nez v3, :cond_2

    iget-object v1, v4, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTranslationY()F

    move-result v1

    iput v1, v0, Landroidx/recyclerview/widget/k0;->p:F

    goto :goto_3

    :cond_2
    iget v3, v0, Landroidx/recyclerview/widget/k0;->s:F

    invoke-static {v2, v1, v3, v1}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result v1

    iput v1, v0, Landroidx/recyclerview/widget/k0;->p:F

    :goto_3
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v6

    iget-object v3, v0, Landroidx/recyclerview/widget/k0;->k:Landroidx/recyclerview/widget/t2;

    iget v4, v0, Landroidx/recyclerview/widget/k0;->o:F

    iget v5, v0, Landroidx/recyclerview/widget/k0;->p:F

    iget v2, v0, Landroidx/recyclerview/widget/k0;->l:I

    const/16 v16, 0x0

    move-object v0, v14

    move-object/from16 v1, p1

    move/from16 v17, v2

    move-object/from16 v2, p2

    move-object/from16 v18, v12

    move v12, v6

    move/from16 v6, v17

    move/from16 v17, v7

    move/from16 v7, v16

    invoke-virtual/range {v0 .. v7}, Landroidx/recyclerview/widget/l0;->g(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;FFIZ)V

    invoke-virtual {v8, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    add-int/lit8 v7, v17, 0x1

    move-object/from16 v12, v18

    goto :goto_1

    :cond_3
    if-eqz v11, :cond_4

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v12

    const/4 v7, 0x1

    move-object v0, v14

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object v3, v11

    move v4, v9

    move v5, v10

    move v6, v13

    invoke-virtual/range {v0 .. v7}, Landroidx/recyclerview/widget/l0;->g(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;FFIZ)V

    invoke-virtual {v8, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_4
    return-void
.end method

.method public final h(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 10

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->b:[F

    invoke-virtual {p0, v0, v2}, Landroidx/recyclerview/widget/n0;->p([FI)V

    aget v3, v0, v1

    aget v0, v0, v2

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    iget-object v4, p0, Landroidx/recyclerview/widget/n0;->p:Ljava/util/ArrayList;

    iget-object p0, p0, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_1

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/k0;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    iget-object v9, v7, Landroidx/recyclerview/widget/k0;->k:Landroidx/recyclerview/widget/t2;

    iget v7, v7, Landroidx/recyclerview/widget/k0;->o:F

    invoke-virtual {p0, p1, p2, v9, v7}, Landroidx/recyclerview/widget/l0;->h(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;F)V

    invoke-virtual {p1, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v6

    invoke-virtual {p0, p1, p2, v0, v3}, Landroidx/recyclerview/widget/l0;->h(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;F)V

    invoke-virtual {p1, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_2
    :goto_2
    add-int/lit8 v5, v5, -0x1

    if-ltz v5, :cond_4

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/recyclerview/widget/k0;

    iget-boolean p1, p0, Landroidx/recyclerview/widget/k0;->r:Z

    if-eqz p1, :cond_3

    iget-boolean p0, p0, Landroidx/recyclerview/widget/k0;->n:Z

    if-nez p0, :cond_3

    invoke-interface {v4, v5}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_2

    :cond_3
    if-nez p1, :cond_2

    move v1, v2

    goto :goto_2

    :cond_4
    if-eqz v1, :cond_5

    invoke-virtual {p2}, Landroid/view/View;->invalidate()V

    :cond_5
    return-void
.end method

.method public final j(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 8

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/recyclerview/widget/n0;->A:Landroidx/recyclerview/widget/j0;

    if-eqz v0, :cond_4

    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecoration(Landroidx/recyclerview/widget/u1;)V

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->removeOnItemTouchListener(Landroidx/recyclerview/widget/b2;)V

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/RecyclerView;->removeOnChildAttachStateChangeListener(Landroidx/recyclerview/widget/z1;)V

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->p:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, -0x1

    add-int/2addr v3, v4

    :goto_0
    if-ltz v3, :cond_1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/recyclerview/widget/k0;

    iget-object v6, v5, Landroidx/recyclerview/widget/k0;->m:Landroid/animation/ValueAnimator;

    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->cancel()V

    iget-object v6, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v5, v5, Landroidx/recyclerview/widget/k0;->k:Landroidx/recyclerview/widget/t2;

    iget-object v7, p0, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    invoke-virtual {v7, v6, v5}, Landroidx/recyclerview/widget/l0;->a(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;)V

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/recyclerview/widget/n0;->w:Landroid/view/View;

    iput v4, p0, Landroidx/recyclerview/widget/n0;->x:I

    iget-object v3, p0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->recycle()V

    iput-object v0, p0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    :cond_2
    iget-object v3, p0, Landroidx/recyclerview/widget/n0;->z:Landroidx/recyclerview/widget/m0;

    if-eqz v3, :cond_3

    iput-boolean v1, v3, Landroidx/recyclerview/widget/m0;->e:Z

    iput-object v0, p0, Landroidx/recyclerview/widget/n0;->z:Landroidx/recyclerview/widget/m0;

    :cond_3
    iget-object v3, p0, Landroidx/recyclerview/widget/n0;->y:Lf/u0;

    if-eqz v3, :cond_4

    iput-object v0, p0, Landroidx/recyclerview/widget/n0;->y:Lf/u0;

    :cond_4
    iput-object p1, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0702c1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iput v0, p0, Landroidx/recyclerview/widget/n0;->f:F

    const v0, 0x7f0702c0

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    iput p1, p0, Landroidx/recyclerview/widget/n0;->g:F

    iget-object p1, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Landroidx/recyclerview/widget/n0;->q:I

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I

    iget-object p1, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    iget-object p1, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->addOnItemTouchListener(Landroidx/recyclerview/widget/b2;)V

    iget-object p1, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->addOnChildAttachStateChangeListener(Landroidx/recyclerview/widget/z1;)V

    new-instance p1, Landroidx/recyclerview/widget/m0;

    invoke-direct {p1, p0}, Landroidx/recyclerview/widget/m0;-><init>(Landroidx/recyclerview/widget/n0;)V

    iput-object p1, p0, Landroidx/recyclerview/widget/n0;->z:Landroidx/recyclerview/widget/m0;

    new-instance p1, Lf/u0;

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Landroidx/recyclerview/widget/n0;->z:Landroidx/recyclerview/widget/m0;

    invoke-direct {p1, v0, v2, v1}, Lf/u0;-><init>(Landroid/content/Context;Landroidx/recyclerview/widget/m0;I)V

    iput-object p1, p0, Landroidx/recyclerview/widget/n0;->y:Lf/u0;

    :cond_5
    return-void
.end method

.method public final k(Landroidx/recyclerview/widget/t2;I)I
    .locals 8

    and-int/lit8 v0, p2, 0xc

    if-eqz v0, :cond_3

    iget v0, p0, Landroidx/recyclerview/widget/n0;->h:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const/16 v2, 0x8

    const/4 v3, 0x4

    if-lez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    iget-object v4, p0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    iget-object v5, p0, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    if-eqz v4, :cond_2

    iget v6, p0, Landroidx/recyclerview/widget/n0;->l:I

    const/4 v7, -0x1

    if-le v6, v7, :cond_2

    iget v6, p0, Landroidx/recyclerview/widget/n0;->g:F

    invoke-virtual {v5, v6}, Landroidx/recyclerview/widget/l0;->d(F)F

    move-result v6

    const/16 v7, 0x3e8

    invoke-virtual {v4, v7, v6}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    iget-object v4, p0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    iget v6, p0, Landroidx/recyclerview/widget/n0;->l:I

    invoke-virtual {v4, v6}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result v4

    iget-object v6, p0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    iget v7, p0, Landroidx/recyclerview/widget/n0;->l:I

    invoke-virtual {v6, v7}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v6

    cmpl-float v1, v4, v1

    if-lez v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    and-int v3, v2, p2

    if-eqz v3, :cond_2

    if-ne v0, v2, :cond_2

    iget v3, p0, Landroidx/recyclerview/widget/n0;->f:F

    cmpl-float v3, v1, v3

    if-ltz v3, :cond_2

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v1, v1, v3

    if-lez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v5, p1}, Landroidx/recyclerview/widget/l0;->c(Landroidx/recyclerview/widget/t2;)F

    move-result p1

    mul-float/2addr p1, v1

    and-int/2addr p2, v0

    if-eqz p2, :cond_3

    iget p0, p0, Landroidx/recyclerview/widget/n0;->h:F

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpl-float p0, p0, p1

    if-lez p0, :cond_3

    return v0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public final l(IILandroid/view/MotionEvent;)V
    .locals 8

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    if-nez v0, :cond_10

    const/4 v0, 0x2

    if-ne p1, v0, :cond_10

    iget p1, p0, Landroidx/recyclerview/widget/n0;->n:I

    if-eq p1, v0, :cond_10

    iget-object p1, p0, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/l0;->f()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v1, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getScrollState()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    return-void

    :cond_1
    iget-object v1, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v1

    iget v3, p0, Landroidx/recyclerview/widget/n0;->l:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p3, v3}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v3

    invoke-virtual {p3, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    iget v5, p0, Landroidx/recyclerview/widget/n0;->d:F

    sub-float/2addr v4, v5

    invoke-virtual {p3, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    iget v5, p0, Landroidx/recyclerview/widget/n0;->e:F

    sub-float/2addr v3, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v5, p0, Landroidx/recyclerview/widget/n0;->q:I

    int-to-float v5, v5

    cmpg-float v6, v4, v5

    if-gez v6, :cond_3

    cmpg-float v5, v3, v5

    if-gez v5, :cond_3

    goto :goto_0

    :cond_3
    cmpl-float v5, v4, v3

    if-lez v5, :cond_4

    invoke-virtual {v1}, Landroidx/recyclerview/widget/x1;->h()Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_0

    :cond_4
    cmpl-float v3, v3, v4

    if-lez v3, :cond_5

    invoke-virtual {v1}, Landroidx/recyclerview/widget/x1;->i()Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {p0, p3}, Landroidx/recyclerview/widget/n0;->o(Landroid/view/MotionEvent;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_6

    :goto_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_6
    iget-object v3, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3, v1}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object v1

    :goto_1
    if-nez v1, :cond_7

    return-void

    :cond_7
    iget-object v3, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v3, v1}, Landroidx/recyclerview/widget/l0;->b(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;)I

    move-result p1

    sget-object v4, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v3}, Ly0/l0;->d(Landroid/view/View;)I

    move-result v3

    const v4, 0x303030

    and-int v5, p1, v4

    if-nez v5, :cond_8

    goto :goto_3

    :cond_8
    not-int v6, v5

    and-int/2addr p1, v6

    if-nez v3, :cond_9

    shr-int/lit8 v3, v5, 0x2

    goto :goto_2

    :cond_9
    shr-int/lit8 v3, v5, 0x1

    const v5, -0x303031

    and-int/2addr v5, v3

    or-int/2addr p1, v5

    and-int/2addr v3, v4

    shr-int/2addr v3, v0

    :goto_2
    or-int/2addr p1, v3

    :goto_3
    const v3, 0xff00

    and-int/2addr p1, v3

    shr-int/lit8 p1, p1, 0x8

    if-nez p1, :cond_a

    return-void

    :cond_a
    invoke-virtual {p3, p2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {p3, p2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p2

    iget v4, p0, Landroidx/recyclerview/widget/n0;->d:F

    sub-float/2addr v3, v4

    iget v4, p0, Landroidx/recyclerview/widget/n0;->e:F

    sub-float/2addr p2, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v5

    iget v6, p0, Landroidx/recyclerview/widget/n0;->q:I

    int-to-float v6, v6

    cmpg-float v7, v4, v6

    if-gez v7, :cond_b

    cmpg-float v6, v5, v6

    if-gez v6, :cond_b

    return-void

    :cond_b
    cmpl-float v4, v4, v5

    const/4 v5, 0x0

    if-lez v4, :cond_d

    cmpg-float p2, v3, v5

    if-gez p2, :cond_c

    and-int/lit8 p2, p1, 0x4

    if-nez p2, :cond_c

    return-void

    :cond_c
    cmpl-float p2, v3, v5

    if-lez p2, :cond_f

    and-int/lit8 p1, p1, 0x8

    if-nez p1, :cond_f

    return-void

    :cond_d
    cmpg-float v3, p2, v5

    if-gez v3, :cond_e

    and-int/lit8 v3, p1, 0x1

    if-nez v3, :cond_e

    return-void

    :cond_e
    cmpl-float p2, p2, v5

    if-lez p2, :cond_f

    and-int/2addr p1, v0

    if-nez p1, :cond_f

    return-void

    :cond_f
    iput v5, p0, Landroidx/recyclerview/widget/n0;->i:F

    iput v5, p0, Landroidx/recyclerview/widget/n0;->h:F

    const/4 p1, 0x0

    invoke-virtual {p3, p1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Landroidx/recyclerview/widget/n0;->l:I

    invoke-virtual {p0, v1, v2}, Landroidx/recyclerview/widget/n0;->t(Landroidx/recyclerview/widget/t2;I)V

    :cond_10
    :goto_4
    return-void
.end method

.method public final m(Landroidx/recyclerview/widget/t2;I)I
    .locals 8

    and-int/lit8 v0, p2, 0x3

    if-eqz v0, :cond_3

    iget v0, p0, Landroidx/recyclerview/widget/n0;->i:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-lez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    iget-object v4, p0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    iget-object v5, p0, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    if-eqz v4, :cond_2

    iget v6, p0, Landroidx/recyclerview/widget/n0;->l:I

    const/4 v7, -0x1

    if-le v6, v7, :cond_2

    iget v6, p0, Landroidx/recyclerview/widget/n0;->g:F

    invoke-virtual {v5, v6}, Landroidx/recyclerview/widget/l0;->d(F)F

    move-result v6

    const/16 v7, 0x3e8

    invoke-virtual {v4, v7, v6}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    iget-object v4, p0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    iget v6, p0, Landroidx/recyclerview/widget/n0;->l:I

    invoke-virtual {v4, v6}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result v4

    iget-object v6, p0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    iget v7, p0, Landroidx/recyclerview/widget/n0;->l:I

    invoke-virtual {v6, v7}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v6

    cmpl-float v1, v6, v1

    if-lez v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v1

    and-int v3, v2, p2

    if-eqz v3, :cond_2

    if-ne v2, v0, :cond_2

    iget v3, p0, Landroidx/recyclerview/widget/n0;->f:F

    cmpl-float v3, v1, v3

    if-ltz v3, :cond_2

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v1, v1, v3

    if-lez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v5, p1}, Landroidx/recyclerview/widget/l0;->c(Landroidx/recyclerview/widget/t2;)F

    move-result p1

    mul-float/2addr p1, v1

    and-int/2addr p2, v0

    if-eqz p2, :cond_3

    iget p0, p0, Landroidx/recyclerview/widget/n0;->i:F

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpl-float p0, p0, p1

    if-lez p0, :cond_3

    return v0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public final n(Landroidx/recyclerview/widget/t2;Z)V
    .locals 3

    iget-object p0, p0, Landroidx/recyclerview/widget/n0;->p:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_2

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/k0;

    iget-object v2, v1, Landroidx/recyclerview/widget/k0;->k:Landroidx/recyclerview/widget/t2;

    if-ne v2, p1, :cond_0

    iget-boolean p1, v1, Landroidx/recyclerview/widget/k0;->q:Z

    or-int/2addr p1, p2

    iput-boolean p1, v1, Landroidx/recyclerview/widget/k0;->q:Z

    iget-boolean p1, v1, Landroidx/recyclerview/widget/k0;->r:Z

    if-nez p1, :cond_1

    iget-object p1, v1, Landroidx/recyclerview/widget/k0;->m:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_2
    return-void
.end method

.method public final o(Landroid/view/MotionEvent;)Landroid/view/View;
    .locals 6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v1, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    if-eqz v1, :cond_0

    iget-object v1, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    iget v2, p0, Landroidx/recyclerview/widget/n0;->j:F

    iget v3, p0, Landroidx/recyclerview/widget/n0;->h:F

    add-float/2addr v2, v3

    iget v3, p0, Landroidx/recyclerview/widget/n0;->k:F

    iget v4, p0, Landroidx/recyclerview/widget/n0;->i:F

    add-float/2addr v3, v4

    invoke-static {v1, v0, p1, v2, v3}, Landroidx/recyclerview/widget/n0;->q(Landroid/view/View;FFFF)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_0
    iget-object v1, p0, Landroidx/recyclerview/widget/n0;->p:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :cond_1
    add-int/lit8 v2, v2, -0x1

    if-ltz v2, :cond_2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/k0;

    iget-object v4, v3, Landroidx/recyclerview/widget/k0;->k:Landroidx/recyclerview/widget/t2;

    iget-object v4, v4, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    iget v5, v3, Landroidx/recyclerview/widget/k0;->o:F

    iget v3, v3, Landroidx/recyclerview/widget/k0;->p:F

    invoke-static {v4, v0, p1, v5, v3}, Landroidx/recyclerview/widget/n0;->q(Landroid/view/View;FFFF)Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v4

    :cond_2
    iget-object p0, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final p([FI)V
    .locals 5

    iget v0, p0, Landroidx/recyclerview/widget/n0;->o:I

    and-int/lit8 v0, v0, 0xc

    const-string v1, " outPosition[0] = "

    const-string v2, "ItemTouchHelper"

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    iget v0, p0, Landroidx/recyclerview/widget/n0;->j:F

    iget v4, p0, Landroidx/recyclerview/widget/n0;->h:F

    add-float/2addr v0, v4

    iget-object v4, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    iget-object v4, v4, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v0, v4

    aput v0, p1, v3

    const-string v0, "getSelectedDxDy: #1 calledBy = "

    invoke-static {v0, p2, v1}, Landroidx/appcompat/widget/b3;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    aget v0, p1, v3

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", mSelectedStartX = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Landroidx/recyclerview/widget/n0;->j:F

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", mDx = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Landroidx/recyclerview/widget/n0;->h:F

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", mSelected.itemView.getLeft() = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    iget-object v0, v0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    iget-object v0, v0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v0

    aput v0, p1, v3

    const-string v0, "getSelectedDxDy: #2 calledBy = "

    invoke-static {v0, p2, v1}, Landroidx/appcompat/widget/b3;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    iget-object v0, v0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    iget p2, p0, Landroidx/recyclerview/widget/n0;->o:I

    and-int/lit8 p2, p2, 0x3

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    iget p2, p0, Landroidx/recyclerview/widget/n0;->k:F

    iget v1, p0, Landroidx/recyclerview/widget/n0;->i:F

    add-float/2addr p2, v1

    iget-object p0, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result p0

    int-to-float p0, p0

    sub-float/2addr p2, p0

    aput p2, p1, v0

    goto :goto_1

    :cond_1
    iget-object p0, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getTranslationY()F

    move-result p0

    aput p0, p1, v0

    :goto_1
    return-void
.end method

.method public final r(Landroidx/recyclerview/widget/t2;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroid/view/View;->isLayoutRequested()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    :cond_0
    iget v2, v0, Landroidx/recyclerview/widget/n0;->n:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    return-void

    :cond_1
    iget-object v2, v0, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v4, v0, Landroidx/recyclerview/widget/n0;->j:F

    iget v5, v0, Landroidx/recyclerview/widget/n0;->h:F

    add-float/2addr v4, v5

    float-to-int v4, v4

    iget v5, v0, Landroidx/recyclerview/widget/n0;->k:F

    iget v6, v0, Landroidx/recyclerview/widget/n0;->i:F

    add-float/2addr v5, v6

    float-to-int v5, v5

    iget-object v6, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v6

    sub-int v6, v5, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v7, v8

    cmpg-float v6, v6, v7

    if-gez v6, :cond_2

    iget-object v6, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v6

    sub-int v6, v4, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v8

    cmpg-float v6, v6, v7

    if-gez v6, :cond_2

    return-void

    :cond_2
    iget-object v6, v0, Landroidx/recyclerview/widget/n0;->u:Ljava/util/ArrayList;

    if-nez v6, :cond_3

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v0, Landroidx/recyclerview/widget/n0;->u:Ljava/util/ArrayList;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v0, Landroidx/recyclerview/widget/n0;->v:Ljava/util/ArrayList;

    goto :goto_0

    :cond_3
    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    iget-object v6, v0, Landroidx/recyclerview/widget/n0;->v:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    :goto_0
    iget v6, v0, Landroidx/recyclerview/widget/n0;->j:F

    iget v7, v0, Landroidx/recyclerview/widget/n0;->h:F

    add-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v7, 0x0

    sub-int/2addr v6, v7

    iget v8, v0, Landroidx/recyclerview/widget/n0;->k:F

    iget v9, v0, Landroidx/recyclerview/widget/n0;->i:F

    add-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    sub-int/2addr v8, v7

    iget-object v9, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getWidth()I

    move-result v9

    add-int/2addr v9, v6

    add-int/2addr v9, v7

    iget-object v10, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getHeight()I

    move-result v10

    add-int/2addr v10, v8

    add-int/2addr v10, v7

    add-int v11, v6, v9

    div-int/2addr v11, v3

    add-int v12, v8, v10

    div-int/2addr v12, v3

    iget-object v13, v0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v13}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v13

    invoke-virtual {v13}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v14

    move v15, v7

    :goto_1
    if-ge v15, v14, :cond_8

    invoke-virtual {v13, v15}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v7

    iget-object v3, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    if-ne v7, v3, :cond_4

    goto/16 :goto_3

    :cond_4
    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v3

    if-lt v3, v8, :cond_7

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v3

    if-gt v3, v10, :cond_7

    invoke-virtual {v7}, Landroid/view/View;->getRight()I

    move-result v3

    if-lt v3, v6, :cond_7

    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v3

    if-le v3, v9, :cond_5

    goto :goto_3

    :cond_5
    iget-object v3, v0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3, v7}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object v3

    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v17

    invoke-virtual {v7}, Landroid/view/View;->getRight()I

    move-result v18

    add-int v18, v18, v17

    const/16 v16, 0x2

    div-int/lit8 v18, v18, 0x2

    sub-int v17, v11, v18

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->abs(I)I

    move-result v17

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v18

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v7

    add-int v7, v7, v18

    div-int/lit8 v7, v7, 0x2

    sub-int v7, v12, v7

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    mul-int v17, v17, v17

    mul-int/2addr v7, v7

    add-int v7, v7, v17

    move/from16 v17, v6

    iget-object v6, v0, Landroidx/recyclerview/widget/n0;->u:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    move/from16 v18, v8

    move/from16 v19, v9

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_2
    if-ge v8, v6, :cond_6

    move/from16 v20, v6

    iget-object v6, v0, Landroidx/recyclerview/widget/n0;->v:Ljava/util/ArrayList;

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-le v7, v6, :cond_6

    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v8, v8, 0x1

    move/from16 v6, v20

    goto :goto_2

    :cond_6
    iget-object v6, v0, Landroidx/recyclerview/widget/n0;->u:Ljava/util/ArrayList;

    invoke-virtual {v6, v9, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v3, v0, Landroidx/recyclerview/widget/n0;->v:Ljava/util/ArrayList;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v9, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_4

    :cond_7
    :goto_3
    move/from16 v17, v6

    move/from16 v18, v8

    move/from16 v19, v9

    const/16 v16, 0x2

    :goto_4
    add-int/lit8 v15, v15, 0x1

    move/from16 v3, v16

    move/from16 v6, v17

    move/from16 v8, v18

    move/from16 v9, v19

    const/4 v7, 0x0

    goto/16 :goto_1

    :cond_8
    iget-object v3, v0, Landroidx/recyclerview/widget/n0;->u:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-nez v6, :cond_9

    return-void

    :cond_9
    iget-object v6, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v6

    add-int/2addr v6, v4

    iget-object v7, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v7

    add-int/2addr v7, v5

    iget-object v8, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getLeft()I

    move-result v8

    sub-int v8, v4, v8

    iget-object v9, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getTop()I

    move-result v9

    sub-int v9, v5, v9

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, -0x1

    :goto_5
    if-ge v13, v10, :cond_f

    invoke-interface {v3, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroidx/recyclerview/widget/t2;

    if-lez v8, :cond_a

    iget-object v11, v15, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getRight()I

    move-result v11

    sub-int/2addr v11, v6

    if-gez v11, :cond_a

    move-object/from16 v17, v3

    iget-object v3, v15, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    move/from16 v18, v6

    iget-object v6, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v6

    if-le v3, v6, :cond_b

    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-le v3, v14, :cond_b

    move v14, v3

    move-object v12, v15

    goto :goto_6

    :cond_a
    move-object/from16 v17, v3

    move/from16 v18, v6

    :cond_b
    :goto_6
    if-gez v8, :cond_c

    iget-object v3, v15, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    sub-int/2addr v3, v4

    if-lez v3, :cond_c

    iget-object v6, v15, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v6

    iget-object v11, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getLeft()I

    move-result v11

    if-ge v6, v11, :cond_c

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-le v3, v14, :cond_c

    move v14, v3

    move-object v12, v15

    :cond_c
    if-gez v9, :cond_d

    iget-object v3, v15, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v3, v5

    if-lez v3, :cond_d

    iget-object v6, v15, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v6

    iget-object v11, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getTop()I

    move-result v11

    if-ge v6, v11, :cond_d

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-le v3, v14, :cond_d

    move v14, v3

    move-object v12, v15

    :cond_d
    if-lez v9, :cond_e

    iget-object v3, v15, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v3

    sub-int/2addr v3, v7

    if-gez v3, :cond_e

    iget-object v6, v15, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v6

    iget-object v11, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getBottom()I

    move-result v11

    if-le v6, v11, :cond_e

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-le v3, v14, :cond_e

    move v14, v3

    move-object v12, v15

    :cond_e
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v3, v17

    move/from16 v6, v18

    goto/16 :goto_5

    :cond_f
    if-nez v12, :cond_10

    iget-object v1, v0, Landroidx/recyclerview/widget/n0;->u:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v0, v0, Landroidx/recyclerview/widget/n0;->v:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void

    :cond_10
    invoke-virtual {v12}, Landroidx/recyclerview/widget/t2;->getAbsoluteAdapterPosition()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroidx/recyclerview/widget/t2;->getAbsoluteAdapterPosition()I

    iget-object v4, v0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v4, v1, v12}, Landroidx/recyclerview/widget/l0;->i(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;Landroidx/recyclerview/widget/t2;)V

    iget-object v2, v0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v4

    instance-of v5, v4, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v6, 0x1

    if-eqz v5, :cond_15

    check-cast v4, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v2, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    iget-object v5, v12, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v7, "Cannot drop a view during a scroll or layout calculation"

    invoke-virtual {v4, v7}, Landroidx/recyclerview/widget/LinearLayoutManager;->f(Ljava/lang/String;)V

    invoke-virtual {v4}, Landroidx/recyclerview/widget/LinearLayoutManager;->P0()V

    invoke-virtual {v4}, Landroidx/recyclerview/widget/LinearLayoutManager;->i1()V

    invoke-static {v2}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v7

    invoke-static {v5}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v8

    if-ge v7, v8, :cond_11

    move v7, v6

    goto :goto_7

    :cond_11
    const/4 v7, -0x1

    :goto_7
    iget-boolean v9, v4, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eqz v9, :cond_13

    if-ne v7, v6, :cond_12

    iget-object v7, v4, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v7}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v7

    iget-object v9, v4, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v5}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v5

    iget-object v9, v4, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v2}, Landroidx/recyclerview/widget/z0;->e(Landroid/view/View;)I

    move-result v2

    add-int/2addr v2, v5

    sub-int/2addr v7, v2

    invoke-virtual {v4, v8, v7}, Landroidx/recyclerview/widget/LinearLayoutManager;->k1(II)V

    goto/16 :goto_8

    :cond_12
    iget-object v2, v4, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v2

    iget-object v7, v4, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v7, v5}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v5

    sub-int/2addr v2, v5

    invoke-virtual {v4, v8, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;->k1(II)V

    goto/16 :goto_8

    :cond_13
    const/4 v9, -0x1

    if-ne v7, v9, :cond_14

    iget-object v2, v4, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2, v5}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v2

    invoke-virtual {v4, v8, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;->k1(II)V

    goto/16 :goto_8

    :cond_14
    iget-object v7, v4, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v7, v5}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v5

    iget-object v7, v4, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v7, v2}, Landroidx/recyclerview/widget/z0;->e(Landroid/view/View;)I

    move-result v2

    sub-int/2addr v5, v2

    invoke-virtual {v4, v8, v5}, Landroidx/recyclerview/widget/LinearLayoutManager;->k1(II)V

    goto :goto_8

    :cond_15
    invoke-virtual {v4}, Landroidx/recyclerview/widget/x1;->h()Z

    move-result v5

    if-eqz v5, :cond_17

    iget-object v5, v12, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v7

    invoke-static {v5}, Landroidx/recyclerview/widget/x1;->F(Landroid/view/View;)I

    move-result v5

    sub-int/2addr v7, v5

    invoke-virtual {v2}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    if-gt v7, v5, :cond_16

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_16
    iget-object v5, v12, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getRight()I

    move-result v7

    invoke-static {v5}, Landroidx/recyclerview/widget/x1;->M(Landroid/view/View;)I

    move-result v5

    add-int/2addr v5, v7

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v7

    invoke-virtual {v2}, Landroid/view/View;->getPaddingRight()I

    move-result v8

    sub-int/2addr v7, v8

    if-lt v5, v7, :cond_17

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_17
    invoke-virtual {v4}, Landroidx/recyclerview/widget/x1;->i()Z

    move-result v4

    if-eqz v4, :cond_19

    iget-object v4, v12, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v5

    invoke-static {v4}, Landroidx/recyclerview/widget/x1;->O(Landroid/view/View;)I

    move-result v4

    sub-int/2addr v5, v4

    invoke-virtual {v2}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    if-gt v5, v4, :cond_18

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_18
    iget-object v4, v12, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v5

    invoke-static {v4}, Landroidx/recyclerview/widget/x1;->y(Landroid/view/View;)I

    move-result v4

    add-int/2addr v4, v5

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-virtual {v2}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    sub-int/2addr v5, v7

    if-lt v4, v5, :cond_19

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_19
    :goto_8
    iget-object v1, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const/16 v2, 0x29

    invoke-static {v2}, Ltm/a;->n0(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->performHapticFeedback(I)Z

    iget-object v1, v0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    iget-object v1, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    iget-object v0, v0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    add-int/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const v3, 0x7f1300bc

    invoke-virtual {v0, v3, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final s(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->w:Landroid/view/View;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Landroidx/recyclerview/widget/n0;->w:Landroid/view/View;

    :cond_0
    return-void
.end method

.method public final t(Landroidx/recyclerview/widget/t2;I)V
    .locals 23

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move/from16 v12, p2

    iget-object v0, v10, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    if-ne v11, v0, :cond_0

    iget v0, v10, Landroidx/recyclerview/widget/n0;->n:I

    if-ne v12, v0, :cond_0

    return-void

    :cond_0
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, v10, Landroidx/recyclerview/widget/n0;->C:J

    iget v3, v10, Landroidx/recyclerview/widget/n0;->n:I

    const/4 v13, 0x1

    invoke-virtual {v10, v11, v13}, Landroidx/recyclerview/widget/n0;->n(Landroidx/recyclerview/widget/t2;Z)V

    iput v12, v10, Landroidx/recyclerview/widget/n0;->n:I

    const/4 v14, 0x2

    if-ne v12, v14, :cond_2

    if-eqz v11, :cond_1

    iget-object v0, v11, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    iput-object v0, v10, Landroidx/recyclerview/widget/n0;->w:Landroid/view/View;

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Must pass a ViewHolder when dragging"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    mul-int/lit8 v0, v12, 0x8

    const/16 v15, 0x8

    add-int/2addr v0, v15

    shl-int v0, v13, v0

    add-int/lit8 v16, v0, -0x1

    iget-object v9, v10, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    const v17, -0x303031

    const v18, 0x303030

    iget-object v7, v10, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    if-eqz v9, :cond_19

    iget-object v0, v9, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v6, 0x0

    if-eqz v0, :cond_18

    if-ne v3, v14, :cond_3

    const/4 v8, 0x0

    goto/16 :goto_7

    :cond_3
    iget v0, v10, Landroidx/recyclerview/widget/n0;->n:I

    if-ne v0, v14, :cond_4

    goto/16 :goto_5

    :cond_4
    iget-object v0, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v7, v0, v9}, Landroidx/recyclerview/widget/l0;->b(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;)I

    move-result v0

    iget-object v1, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    sget-object v2, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v1}, Ly0/l0;->d(Landroid/view/View;)I

    move-result v1

    and-int v2, v0, v18

    if-nez v2, :cond_5

    move v1, v0

    goto :goto_2

    :cond_5
    not-int v4, v2

    and-int/2addr v4, v0

    if-nez v1, :cond_6

    shr-int/lit8 v1, v2, 0x2

    goto :goto_1

    :cond_6
    shr-int/lit8 v1, v2, 0x1

    and-int v2, v1, v17

    or-int/2addr v4, v2

    and-int v1, v1, v18

    shr-int/2addr v1, v14

    :goto_1
    or-int/2addr v1, v4

    :goto_2
    const v2, 0xff00

    and-int/2addr v1, v2

    shr-int/2addr v1, v15

    if-nez v1, :cond_7

    goto/16 :goto_5

    :cond_7
    and-int/2addr v0, v2

    shr-int/2addr v0, v15

    iget v2, v10, Landroidx/recyclerview/widget/n0;->h:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v4, v10, Landroidx/recyclerview/widget/n0;->i:F

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v2, v2, v4

    const v4, -0xc0c0d

    const v5, 0xc0c0c

    if-lez v2, :cond_b

    invoke-virtual {v10, v9, v1}, Landroidx/recyclerview/widget/n0;->k(Landroidx/recyclerview/widget/t2;I)I

    move-result v2

    if-lez v2, :cond_a

    and-int/2addr v0, v2

    if-nez v0, :cond_f

    iget-object v0, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v0}, Ly0/l0;->d(Landroid/view/View;)I

    move-result v0

    and-int v1, v2, v5

    if-nez v1, :cond_8

    goto :goto_6

    :cond_8
    not-int v8, v1

    and-int/2addr v2, v8

    if-nez v0, :cond_9

    :goto_3
    shl-int/lit8 v0, v1, 0x2

    goto :goto_4

    :cond_9
    shl-int/lit8 v0, v1, 0x1

    and-int v1, v0, v4

    or-int/2addr v2, v1

    and-int/2addr v0, v5

    shl-int/2addr v0, v14

    :goto_4
    or-int/2addr v0, v2

    move v2, v0

    goto :goto_6

    :cond_a
    invoke-virtual {v10, v9, v1}, Landroidx/recyclerview/widget/n0;->m(Landroidx/recyclerview/widget/t2;I)I

    move-result v2

    if-lez v2, :cond_e

    goto :goto_6

    :cond_b
    invoke-virtual {v10, v9, v1}, Landroidx/recyclerview/widget/n0;->m(Landroidx/recyclerview/widget/t2;I)I

    move-result v2

    if-lez v2, :cond_c

    goto :goto_6

    :cond_c
    invoke-virtual {v10, v9, v1}, Landroidx/recyclerview/widget/n0;->k(Landroidx/recyclerview/widget/t2;I)I

    move-result v2

    if-lez v2, :cond_e

    and-int/2addr v0, v2

    if-nez v0, :cond_f

    iget-object v0, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v0}, Ly0/l0;->d(Landroid/view/View;)I

    move-result v0

    and-int v1, v2, v5

    if-nez v1, :cond_d

    goto :goto_6

    :cond_d
    not-int v8, v1

    and-int/2addr v2, v8

    if-nez v0, :cond_9

    goto :goto_3

    :cond_e
    :goto_5
    const/4 v2, 0x0

    :cond_f
    :goto_6
    move v8, v2

    :goto_7
    iget-object v0, v10, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    iput-object v6, v10, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    :cond_10
    const/4 v0, 0x4

    const/4 v1, 0x0

    if-eq v8, v13, :cond_12

    if-eq v8, v14, :cond_12

    if-eq v8, v0, :cond_11

    if-eq v8, v15, :cond_11

    const/16 v2, 0x10

    if-eq v8, v2, :cond_11

    const/16 v2, 0x20

    if-eq v8, v2, :cond_11

    move/from16 v20, v1

    move/from16 v21, v20

    goto :goto_8

    :cond_11
    iget v2, v10, Landroidx/recyclerview/widget/n0;->h:F

    invoke-static {v2}, Ljava/lang/Math;->signum(F)F

    move-result v2

    iget-object v4, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v2, v4

    move/from16 v21, v1

    move/from16 v20, v2

    goto :goto_8

    :cond_12
    iget v2, v10, Landroidx/recyclerview/widget/n0;->i:F

    invoke-static {v2}, Ljava/lang/Math;->signum(F)F

    move-result v2

    iget-object v4, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v2, v4

    move/from16 v20, v1

    move/from16 v21, v2

    :goto_8
    if-ne v3, v14, :cond_13

    iget-object v0, v10, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    iget-object v0, v0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    iget-object v1, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    new-array v2, v13, [Ljava/lang/Object;

    iget-object v4, v10, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/t2;->getLayoutPosition()I

    move-result v4

    add-int/2addr v4, v13

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v19, 0x0

    aput-object v4, v2, v19

    const v4, 0x7f1300bd

    invoke-virtual {v1, v4, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    move v5, v15

    goto :goto_9

    :cond_13
    const/16 v19, 0x0

    if-lez v8, :cond_14

    move v5, v14

    goto :goto_9

    :cond_14
    move v5, v0

    :goto_9
    iget-object v0, v10, Landroidx/recyclerview/widget/n0;->b:[F

    const/4 v1, 0x3

    invoke-virtual {v10, v0, v1}, Landroidx/recyclerview/widget/n0;->p([FI)V

    aget v4, v0, v19

    aget v22, v0, v13

    new-instance v2, Landroidx/recyclerview/widget/k0;

    move-object v0, v2

    move-object/from16 v1, p0

    move-object v13, v2

    move-object v2, v9

    move v14, v5

    move/from16 v5, v22

    move/from16 v6, v20

    move-object/from16 v20, v7

    move/from16 v7, v21

    move-object/from16 v19, v9

    invoke-direct/range {v0 .. v9}, Landroidx/recyclerview/widget/k0;-><init>(Landroidx/recyclerview/widget/n0;Landroidx/recyclerview/widget/t2;IFFFFILandroidx/recyclerview/widget/t2;)V

    iget-object v0, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getItemAnimator()Landroidx/recyclerview/widget/t1;

    move-result-object v0

    if-nez v0, :cond_16

    if-ne v14, v15, :cond_15

    const-wide/16 v0, 0xc8

    goto :goto_a

    :cond_15
    const-wide/16 v0, 0xfa

    goto :goto_a

    :cond_16
    if-ne v14, v15, :cond_17

    invoke-virtual {v0}, Landroidx/recyclerview/widget/t1;->h()V

    const-wide/16 v0, 0x190

    goto :goto_a

    :cond_17
    invoke-virtual {v0}, Landroidx/recyclerview/widget/t1;->i()J

    move-result-wide v0

    :goto_a
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "select: setDuration = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ItemTouchHelper"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, v13, Landroidx/recyclerview/widget/k0;->m:Landroid/animation/ValueAnimator;

    invoke-virtual {v2, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v0, v10, Landroidx/recyclerview/widget/n0;->p:Ljava/util/ArrayList;

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v13, Landroidx/recyclerview/widget/k0;->k:Landroidx/recyclerview/widget/t2;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/t2;->setIsRecyclable(Z)V

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    move-object/from16 v0, v19

    move-object/from16 v3, v20

    const/4 v2, 0x0

    const/4 v8, 0x1

    goto :goto_b

    :cond_18
    move-object/from16 v20, v7

    move-object v0, v9

    const/4 v1, 0x0

    iget-object v2, v0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v10, v2}, Landroidx/recyclerview/widget/n0;->s(Landroid/view/View;)V

    iget-object v2, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    move-object/from16 v3, v20

    invoke-virtual {v3, v2, v0}, Landroidx/recyclerview/widget/l0;->a(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;)V

    move v8, v1

    const/4 v2, 0x0

    :goto_b
    iput-object v2, v10, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    goto :goto_c

    :cond_19
    move-object v3, v7

    move-object v0, v9

    const/4 v1, 0x0

    move v8, v1

    :goto_c
    if-eqz v11, :cond_1c

    iget-object v2, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3, v2, v11}, Landroidx/recyclerview/widget/l0;->b(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;)I

    move-result v4

    sget-object v5, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v2}, Ly0/l0;->d(Landroid/view/View;)I

    move-result v2

    and-int v5, v4, v18

    if-nez v5, :cond_1a

    goto :goto_e

    :cond_1a
    not-int v6, v5

    and-int/2addr v4, v6

    if-nez v2, :cond_1b

    const/4 v2, 0x2

    goto :goto_d

    :cond_1b
    const/4 v2, 0x2

    const/4 v6, 0x1

    shr-int/2addr v5, v6

    and-int v6, v5, v17

    or-int/2addr v4, v6

    and-int v5, v5, v18

    :goto_d
    shr-int/2addr v5, v2

    or-int/2addr v4, v5

    :goto_e
    and-int v2, v4, v16

    iget v4, v10, Landroidx/recyclerview/widget/n0;->n:I

    mul-int/2addr v4, v15

    shr-int/2addr v2, v4

    iput v2, v10, Landroidx/recyclerview/widget/n0;->o:I

    iget-object v2, v11, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    iput v2, v10, Landroidx/recyclerview/widget/n0;->j:F

    iget-object v2, v11, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v2

    int-to-float v2, v2

    iput v2, v10, Landroidx/recyclerview/widget/n0;->k:F

    iput-object v11, v10, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    :cond_1c
    iget-object v2, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_1e

    iget-object v4, v10, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    if-eqz v4, :cond_1d

    const/4 v4, 0x1

    goto :goto_f

    :cond_1d
    move v4, v1

    :goto_f
    invoke-interface {v2, v4}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_1e
    if-nez v8, :cond_1f

    iget-object v2, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v2

    const/4 v4, 0x1

    iput-boolean v4, v2, Landroidx/recyclerview/widget/x1;->l:Z

    :cond_1f
    iget v2, v10, Landroidx/recyclerview/widget/n0;->n:I

    if-nez v2, :cond_20

    invoke-virtual {v3, v0, v2}, Landroidx/recyclerview/widget/l0;->j(Landroidx/recyclerview/widget/t2;I)V

    goto :goto_10

    :cond_20
    iget-object v0, v10, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v3, v0, v2}, Landroidx/recyclerview/widget/l0;->j(Landroidx/recyclerview/widget/t2;I)V

    :goto_10
    const/4 v0, 0x2

    if-ne v12, v0, :cond_21

    iget-object v0, v10, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    iget-object v0, v0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->performHapticFeedback(I)Z

    iget-object v0, v10, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    iget-object v0, v0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    iget-object v2, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, v10, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v5}, Landroidx/recyclerview/widget/t2;->getLayoutPosition()I

    move-result v5

    add-int/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v1

    const v1, 0x7f1300be

    invoke-virtual {v2, v1, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_21
    iget-object v0, v10, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final u(IILandroid/view/MotionEvent;)V
    .locals 4

    invoke-virtual {p3, p2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p3, p2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p2

    iget p3, p0, Landroidx/recyclerview/widget/n0;->d:F

    sub-float p3, v0, p3

    iput p3, p0, Landroidx/recyclerview/widget/n0;->h:F

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "updateDxDy: mDx = "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroidx/recyclerview/widget/n0;->h:F

    const-string v2, " = (x = "

    const-string v3, " - mInitialTouchX = "

    invoke-static {p3, v1, v2, v0, v3}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    iget v0, p0, Landroidx/recyclerview/widget/n0;->d:F

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "ItemTouchHelper"

    invoke-static {v0, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget p3, p0, Landroidx/recyclerview/widget/n0;->e:F

    sub-float/2addr p2, p3

    iput p2, p0, Landroidx/recyclerview/widget/n0;->i:F

    and-int/lit8 p2, p1, 0x4

    const/4 p3, 0x0

    if-nez p2, :cond_0

    iget p2, p0, Landroidx/recyclerview/widget/n0;->h:F

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Landroidx/recyclerview/widget/n0;->h:F

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "updateDxDy: direction LEFT mDx = "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroidx/recyclerview/widget/n0;->h:F

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    and-int/lit8 p2, p1, 0x8

    if-nez p2, :cond_1

    iget p2, p0, Landroidx/recyclerview/widget/n0;->h:F

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    iput p2, p0, Landroidx/recyclerview/widget/n0;->h:F

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "updateDxDy: direction RIGHT mDx = "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroidx/recyclerview/widget/n0;->h:F

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    and-int/lit8 p2, p1, 0x1

    if-nez p2, :cond_2

    iget p2, p0, Landroidx/recyclerview/widget/n0;->i:F

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Landroidx/recyclerview/widget/n0;->i:F

    :cond_2
    and-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_3

    iget p1, p0, Landroidx/recyclerview/widget/n0;->i:F

    invoke-static {p3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Landroidx/recyclerview/widget/n0;->i:F

    :cond_3
    return-void
.end method
