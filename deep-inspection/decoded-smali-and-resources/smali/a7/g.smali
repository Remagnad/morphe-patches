.class public final synthetic La7/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, La7/g;->e:I

    iput-object p2, p0, La7/g;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    iget v0, p0, La7/g;->e:I

    const-string v1, "this$0"

    const-string v2, "null cannot be cast to non-null type kotlin.Float"

    iget-object p0, p0, La7/g;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    check-cast p0, Lal/b;

    sget v0, Lal/b;->h:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lal/b;->e(F)V

    return-void

    :pswitch_1
    check-cast p0, Lqe/k;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "valueAnimator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lqe/k;->o:Landroid/animation/ObjectAnimator;

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/animation/ValueAnimator;->setCurrentFraction(F)V

    :cond_0
    return-void

    :pswitch_2
    check-cast p0, Lie/u;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lie/u;->a(F)V

    return-void

    :pswitch_3
    check-cast p0, Lie/f;

    sget v0, Lie/f;->u:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0}, Lie/f;->getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object p0

    const/4 v0, 0x1

    int-to-float v0, v0

    sub-float/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->v(F)V

    return-void

    :pswitch_4
    check-cast p0, Lud/a;

    const-string v0, "$binding"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "binding.taskBar"

    iget-object p0, p0, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->setScale(Landroid/view/View;F)V

    return-void

    :pswitch_5
    check-cast p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    invoke-static {p0, p1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->a(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_6
    check-cast p0, Landroid/view/ViewGroup;

    const-string v0, "$viewGroup"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    const-string v1, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void

    :pswitch_7
    check-cast p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->c(Lcom/honeyspace/ui/common/tips/TaskbarTips;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_8
    check-cast p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->c(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_9
    check-cast p0, Lcom/honeyspace/transition/anim/ContentsAnimator;

    invoke-static {p0, p1}, Lcom/honeyspace/transition/anim/ContentsAnimator;->a(Lcom/honeyspace/transition/anim/ContentsAnimator;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_a
    check-cast p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->a(Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_b
    check-cast p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->c(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_c
    check-cast p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->b(Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_d
    check-cast p0, La7/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object p0, p0, La7/m;->d:Lcom/google/android/material/internal/CheckableImageButton;

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void

    :goto_0
    check-cast p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    sget v0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->k:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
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
