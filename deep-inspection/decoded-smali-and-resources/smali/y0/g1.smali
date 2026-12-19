.class public final synthetic Ly0/g1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Ly0/g1;->e:I

    iput-object p2, p0, Ly0/g1;->h:Ljava/lang/Object;

    iput-object p3, p0, Ly0/g1;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 2
    const/16 v0, 0x9

    iput v0, p0, Ly0/g1;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly0/g1;->i:Ljava/lang/Object;

    iput-object p2, p0, Ly0/g1;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 12

    iget v0, p0, Ly0/g1;->e:I

    const/4 v1, 0x0

    const-string v2, "null cannot be cast to non-null type kotlin.Int"

    const-string v3, "it"

    const-string v4, "this$0"

    iget-object v5, p0, Ly0/g1;->i:Ljava/lang/Object;

    iget-object p0, p0, Ly0/g1;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    check-cast p0, Landroid/animation/ValueAnimator;

    check-cast v5, Lqe/k;

    invoke-static {v5, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    iget-object p1, v5, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lqe/h;

    invoke-direct {v9, v5, p0, v1}, Lqe/h;-><init>(Lqe/k;FLkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :pswitch_1
    check-cast p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    check-cast v5, Landroid/animation/ValueAnimator;

    sget v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->v:I

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lie/v1;

    invoke-direct {v9, v5, p0, v1}, Lie/v1;-><init>(Landroid/animation/ValueAnimator;Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :pswitch_2
    check-cast p0, Lkotlin/jvm/internal/x;

    check-cast v5, Landroidx/viewpager2/widget/ViewPager2;

    const-string v0, "$previousValue"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$this_setCurrentItem"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "valueAnimator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget v0, p0, Lkotlin/jvm/internal/x;->e:I

    sub-int v0, p1, v0

    int-to-float v0, v0

    neg-float v0, v0

    iget-object v1, v5, Landroidx/viewpager2/widget/ViewPager2;->t:Lw3/b;

    iget-object v2, v1, Lw3/b;->b:Lw3/e;

    iget-boolean v2, v2, Lw3/e;->m:Z

    if-nez v2, :cond_0

    goto :goto_4

    :cond_0
    iget v2, v1, Lw3/b;->f:F

    sub-float/2addr v2, v0

    iput v2, v1, Lw3/b;->f:F

    iget v0, v1, Lw3/b;->g:I

    int-to-float v0, v0

    sub-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v2, v1, Lw3/b;->g:I

    add-int/2addr v2, v0

    iput v2, v1, Lw3/b;->g:I

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iget-object v2, v1, Lw3/b;->a:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v2}, Landroidx/viewpager2/widget/ViewPager2;->getOrientation()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    move v2, v3

    :goto_0
    if-eqz v2, :cond_2

    move v4, v0

    goto :goto_1

    :cond_2
    move v4, v3

    :goto_1
    if-eqz v2, :cond_3

    move v0, v3

    :cond_3
    const/4 v3, 0x0

    if-eqz v2, :cond_4

    iget v7, v1, Lw3/b;->f:F

    move v8, v7

    goto :goto_2

    :cond_4
    move v8, v3

    :goto_2
    if-eqz v2, :cond_5

    move v9, v3

    goto :goto_3

    :cond_5
    iget v2, v1, Lw3/b;->f:F

    move v9, v2

    :goto_3
    iget-object v2, v1, Lw3/b;->c:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v4, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    const/4 v7, 0x2

    iget-wide v3, v1, Lw3/b;->h:J

    const/4 v10, 0x0

    invoke-static/range {v3 .. v10}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    iget-object v1, v1, Lw3/b;->d:Landroid/view/VelocityTracker;

    invoke-virtual {v1, v0}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    :goto_4
    iput p1, p0, Lkotlin/jvm/internal/x;->e:I

    return-void

    :pswitch_3
    check-cast p0, Leb/i1;

    check-cast v5, Landroid/animation/ValueAnimator;

    const-string v0, "$this_with"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    invoke-interface {p0, p1}, Leb/i1;->e(F)V

    return-void

    :pswitch_4
    check-cast p0, Leb/n1;

    check-cast v5, Lcom/honeyspace/sdk/HoneyState;

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$state"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "anim"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Leb/n1;->i:Lhb/i0;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    invoke-virtual {p0, v5, p1}, Lhb/i0;->n(Lcom/honeyspace/sdk/HoneyState;F)V

    return-void

    :pswitch_5
    check-cast p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation;

    check-cast v5, Landroid/view/View;

    invoke-static {p0, v5, p1}, Lcom/honeyspace/transition/anim/RevealOutlineAnimation;->a(Lcom/honeyspace/transition/anim/RevealOutlineAnimation;Landroid/view/View;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_6
    check-cast p0, Landroid/view/ViewGroup$LayoutParams;

    check-cast v5, Landroid/view/View;

    sget v0, Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/AnimatableRecyclerView;->h:I

    const-string v0, "$view"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v5, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :pswitch_7
    check-cast p0, Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer;

    check-cast v5, Landroid/animation/ValueAnimator;

    invoke-static {p0, v5, p1}, Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer;->c(Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer;Landroid/animation/ValueAnimator;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_8
    check-cast p0, Lf/u0;

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    check-cast p0, Lf/c1;

    iget-object p0, p0, Lf/c1;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :goto_5
    check-cast v5, Landroid/view/View;

    check-cast p0, Landroid/view/View;

    invoke-static {v5, p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->a(Landroid/view/View;Landroid/view/View;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
