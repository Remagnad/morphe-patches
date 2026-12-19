.class public final Lfd/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/viewpager2/widget/ViewPager2;


# direct methods
.method public synthetic constructor <init>(Landroidx/viewpager2/widget/ViewPager2;I)V
    .locals 0

    iput p2, p0, Lfd/u;->e:I

    iput-object p1, p0, Lfd/u;->h:Landroidx/viewpager2/widget/ViewPager2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    iget p0, p0, Lfd/u;->e:I

    const-string v0, "animator"

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 5

    iget v0, p0, Lfd/u;->e:I

    const-string v1, "animator"

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lfd/u;->h:Landroidx/viewpager2/widget/ViewPager2;

    iget-object p1, p0, Landroidx/viewpager2/widget/ViewPager2;->t:Lw3/b;

    iget-object v0, p1, Lw3/b;->b:Lw3/e;

    iget-boolean v1, v0, Lw3/e;->m:Z

    const/4 v2, 0x1

    if-nez v1, :cond_0

    goto/16 :goto_2

    :cond_0
    iget v3, v0, Lw3/e;->f:I

    const/4 v4, 0x0

    if-ne v3, v2, :cond_1

    move v3, v2

    goto :goto_0

    :cond_1
    move v3, v4

    :goto_0
    if-eqz v3, :cond_2

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    iput-boolean v4, v0, Lw3/e;->m:Z

    invoke-virtual {v0}, Lw3/e;->g()V

    iget-object v1, v0, Lw3/e;->g:Lw3/d;

    iget v3, v1, Lw3/d;->c:I

    if-nez v3, :cond_4

    iget v1, v1, Lw3/d;->a:I

    iget v3, v0, Lw3/e;->h:I

    if-eq v1, v3, :cond_3

    invoke-virtual {v0, v1}, Lw3/e;->c(I)V

    :cond_3
    invoke-virtual {v0, v4}, Lw3/e;->d(I)V

    invoke-virtual {v0}, Lw3/e;->e()V

    goto :goto_1

    :cond_4
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lw3/e;->d(I)V

    :goto_1
    iget-object v0, p1, Lw3/b;->d:Landroid/view/VelocityTracker;

    iget v1, p1, Lw3/b;->e:I

    int-to-float v1, v1

    const/16 v3, 0x3e8

    invoke-virtual {v0, v3, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    float-to-int v0, v0

    iget-object v3, p1, Lw3/b;->c:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3, v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->fling(II)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object p1, p1, Lw3/b;->a:Landroidx/viewpager2/widget/ViewPager2;

    iget-object v0, p1, Landroidx/viewpager2/widget/ViewPager2;->q:Lw3/n;

    iget-object v1, p1, Landroidx/viewpager2/widget/ViewPager2;->m:Lw3/j;

    invoke-virtual {v0, v1}, Lw3/n;->e(Landroidx/recyclerview/widget/x1;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    iget-object v1, p1, Landroidx/viewpager2/widget/ViewPager2;->q:Lw3/n;

    iget-object v3, p1, Landroidx/viewpager2/widget/ViewPager2;->m:Lw3/j;

    invoke-virtual {v1, v3, v0}, Landroidx/recyclerview/widget/b1;->b(Landroidx/recyclerview/widget/x1;Landroid/view/View;)[I

    move-result-object v0

    aget v1, v0, v4

    if-nez v1, :cond_6

    aget v3, v0, v2

    if-eqz v3, :cond_7

    :cond_6
    iget-object p1, p1, Landroidx/viewpager2/widget/ViewPager2;->p:Lw3/o;

    aget v0, v0, v2

    invoke-virtual {p1, v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(II)V

    :cond_7
    :goto_2
    invoke-virtual {p0, v2}, Landroidx/viewpager2/widget/ViewPager2;->setUserInputEnabled(Z)V

    return-void

    :goto_3
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 1

    iget p0, p0, Lfd/u;->e:I

    const-string v0, "animator"

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 11

    iget v0, p0, Lfd/u;->e:I

    const-string v1, "animator"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lfd/u;->h:Landroidx/viewpager2/widget/ViewPager2;

    iget-object p1, p0, Landroidx/viewpager2/widget/ViewPager2;->t:Lw3/b;

    iget-object v0, p1, Lw3/b;->b:Lw3/e;

    iget v1, v0, Lw3/e;->f:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    move v1, v3

    goto :goto_1

    :cond_0
    move v1, v2

    :goto_1
    if-eqz v1, :cond_1

    goto :goto_4

    :cond_1
    iput v2, p1, Lw3/b;->g:I

    int-to-float v1, v2

    iput v1, p1, Lw3/b;->f:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iput-wide v4, p1, Lw3/b;->h:J

    iget-object v1, p1, Lw3/b;->d:Landroid/view/VelocityTracker;

    if-nez v1, :cond_2

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    iput-object v1, p1, Lw3/b;->d:Landroid/view/VelocityTracker;

    iget-object v1, p1, Lw3/b;->a:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v1

    iput v1, p1, Lw3/b;->e:I

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Landroid/view/VelocityTracker;->clear()V

    :goto_2
    const/4 v1, 0x4

    iput v1, v0, Lw3/e;->e:I

    invoke-virtual {v0, v3}, Lw3/e;->f(Z)V

    iget v0, v0, Lw3/e;->f:I

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    move v3, v2

    :goto_3
    if-nez v3, :cond_4

    iget-object v0, p1, Lw3/b;->c:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->stopScroll()V

    :cond_4
    iget-wide v5, p1, Lw3/b;->h:J

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-wide v3, v5

    invoke-static/range {v3 .. v10}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    iget-object p1, p1, Lw3/b;->d:Landroid/view/VelocityTracker;

    invoke-virtual {p1, v0}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    :goto_4
    invoke-virtual {p0, v2}, Landroidx/viewpager2/widget/ViewPager2;->setUserInputEnabled(Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
