.class public final Landroidx/recyclerview/widget/j0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/recyclerview/widget/b2;


# instance fields
.field public final synthetic a:Landroidx/recyclerview/widget/n0;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/n0;)V
    .locals 0

    iput-object p1, p0, Landroidx/recyclerview/widget/j0;->a:Landroidx/recyclerview/widget/n0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/MotionEvent;)V
    .locals 8

    iget-object p0, p0, Landroidx/recyclerview/widget/j0;->a:Landroidx/recyclerview/widget/n0;

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->y:Lf/u0;

    iget-object v0, v0, Lf/u0;->h:Ljava/lang/Object;

    check-cast v0, Ly0/f;

    check-cast v0, Lj4/c;

    iget-object v0, v0, Lj4/c;->h:Ljava/lang/Object;

    check-cast v0, Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    :cond_0
    iget v0, p0, Landroidx/recyclerview/widget/n0;->l:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    iget v2, p0, Landroidx/recyclerview/widget/n0;->l:I

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v2

    if-ltz v2, :cond_2

    invoke-virtual {p0, v0, v2, p1}, Landroidx/recyclerview/widget/n0;->l(IILandroid/view/MotionEvent;)V

    :cond_2
    iget-object v3, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    if-nez v3, :cond_3

    return-void

    :cond_3
    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eq v0, v5, :cond_9

    const/4 v7, 0x2

    if-eq v0, v7, :cond_7

    const/4 v2, 0x3

    if-eq v0, v2, :cond_6

    const/4 v1, 0x6

    if-eq v0, v1, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iget v2, p0, Landroidx/recyclerview/widget/n0;->l:I

    if-ne v1, v2, :cond_a

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    move v5, v6

    :goto_0
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iput v1, p0, Landroidx/recyclerview/widget/n0;->l:I

    iget v1, p0, Landroidx/recyclerview/widget/n0;->o:I

    invoke-virtual {p0, v1, v0, p1}, Landroidx/recyclerview/widget/n0;->u(IILandroid/view/MotionEvent;)V

    goto :goto_2

    :cond_6
    iget-object p1, p0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->clear()V

    goto :goto_1

    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getButtonState()I

    move-result v0

    const/16 v5, 0x20

    if-ne v0, v5, :cond_8

    invoke-virtual {p0, v4, v6}, Landroidx/recyclerview/widget/n0;->t(Landroidx/recyclerview/widget/t2;I)V

    iput v1, p0, Landroidx/recyclerview/widget/n0;->l:I

    goto :goto_2

    :cond_8
    if-ltz v2, :cond_a

    iget v0, p0, Landroidx/recyclerview/widget/n0;->o:I

    invoke-virtual {p0, v0, v2, p1}, Landroidx/recyclerview/widget/n0;->u(IILandroid/view/MotionEvent;)V

    invoke-virtual {p0, v3}, Landroidx/recyclerview/widget/n0;->r(Landroidx/recyclerview/widget/t2;)V

    iget-object p1, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->s:Landroidx/recyclerview/widget/y;

    invoke-virtual {p1, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-virtual {v0}, Landroidx/recyclerview/widget/y;->run()V

    iget-object p0, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_2

    :cond_9
    :goto_1
    invoke-virtual {p0, v4, v6}, Landroidx/recyclerview/widget/n0;->t(Landroidx/recyclerview/widget/t2;I)V

    iput v1, p0, Landroidx/recyclerview/widget/n0;->l:I

    :cond_a
    :goto_2
    return-void
.end method

.method public final d(Landroid/view/MotionEvent;)Z
    .locals 9

    iget-object p0, p0, Landroidx/recyclerview/widget/j0;->a:Landroidx/recyclerview/widget/n0;

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->y:Lf/u0;

    iget-object v0, v0, Lf/u0;->h:Ljava/lang/Object;

    check-cast v0, Ly0/f;

    check-cast v0, Lj4/c;

    iget-object v0, v0, Lj4/c;->h:Ljava/lang/Object;

    check-cast v0, Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_5

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Landroidx/recyclerview/widget/n0;->l:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Landroidx/recyclerview/widget/n0;->d:F

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "onInterceptTouchEvent: #1 set mInitialTouchX = "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Landroidx/recyclerview/widget/n0;->d:F

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "ItemTouchHelper"

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Landroidx/recyclerview/widget/n0;->e:F

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    :cond_0
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    if-nez v0, :cond_8

    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->p:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/n0;->o(Landroid/view/MotionEvent;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    add-int/2addr v7, v1

    :goto_0
    if-ltz v7, :cond_3

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/k0;

    iget-object v8, v1, Landroidx/recyclerview/widget/k0;->k:Landroidx/recyclerview/widget/t2;

    iget-object v8, v8, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    if-ne v8, v6, :cond_2

    move-object v2, v1

    goto :goto_1

    :cond_2
    add-int/lit8 v7, v7, -0x1

    goto :goto_0

    :cond_3
    :goto_1
    if-eqz v2, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onInterceptTouchEvent: #2 mInitialTouchX = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroidx/recyclerview/widget/n0;->d:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " animation.mX = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v2, Landroidx/recyclerview/widget/k0;->o:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget v0, p0, Landroidx/recyclerview/widget/n0;->d:F

    iget v1, v2, Landroidx/recyclerview/widget/k0;->o:F

    sub-float/2addr v0, v1

    iput v0, p0, Landroidx/recyclerview/widget/n0;->d:F

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onInterceptTouchEvent: #2 set mInitialTouchX = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroidx/recyclerview/widget/n0;->d:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget v0, p0, Landroidx/recyclerview/widget/n0;->e:F

    iget v1, v2, Landroidx/recyclerview/widget/k0;->p:F

    sub-float/2addr v0, v1

    iput v0, p0, Landroidx/recyclerview/widget/n0;->e:F

    iget-object v0, v2, Landroidx/recyclerview/widget/k0;->k:Landroidx/recyclerview/widget/t2;

    invoke-virtual {p0, v0, v3}, Landroidx/recyclerview/widget/n0;->n(Landroidx/recyclerview/widget/t2;Z)V

    iget-object v1, p0, Landroidx/recyclerview/widget/n0;->a:Ljava/util/ArrayList;

    iget-object v5, v0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    iget-object v5, p0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v5, v0}, Landroidx/recyclerview/widget/l0;->a(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;)V

    :cond_4
    iget v1, v2, Landroidx/recyclerview/widget/k0;->l:I

    invoke-virtual {p0, v0, v1}, Landroidx/recyclerview/widget/n0;->t(Landroidx/recyclerview/widget/t2;I)V

    iget v0, p0, Landroidx/recyclerview/widget/n0;->o:I

    invoke-virtual {p0, v0, v4, p1}, Landroidx/recyclerview/widget/n0;->u(IILandroid/view/MotionEvent;)V

    goto :goto_3

    :cond_5
    const/4 v5, 0x3

    if-eq v0, v5, :cond_7

    if-ne v0, v3, :cond_6

    goto :goto_2

    :cond_6
    iget v2, p0, Landroidx/recyclerview/widget/n0;->l:I

    if-eq v2, v1, :cond_8

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    if-ltz v1, :cond_8

    invoke-virtual {p0, v0, v1, p1}, Landroidx/recyclerview/widget/n0;->l(IILandroid/view/MotionEvent;)V

    goto :goto_3

    :cond_7
    :goto_2
    iput v1, p0, Landroidx/recyclerview/widget/n0;->l:I

    invoke-virtual {p0, v2, v4}, Landroidx/recyclerview/widget/n0;->t(Landroidx/recyclerview/widget/t2;I)V

    :cond_8
    :goto_3
    iget-object v0, p0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    :cond_9
    iget-object p0, p0, Landroidx/recyclerview/widget/n0;->c:Landroidx/recyclerview/widget/t2;

    if-eqz p0, :cond_a

    goto :goto_4

    :cond_a
    move v3, v4

    :goto_4
    return v3
.end method

.method public final e(Z)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x0

    iget-object p0, p0, Landroidx/recyclerview/widget/j0;->a:Landroidx/recyclerview/widget/n0;

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroidx/recyclerview/widget/n0;->t(Landroidx/recyclerview/widget/t2;I)V

    return-void
.end method
