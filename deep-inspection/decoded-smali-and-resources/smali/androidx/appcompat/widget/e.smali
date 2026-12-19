.class public final Landroidx/appcompat/widget/e;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/appcompat/widget/e;->e:I

    iput-object p2, p0, Landroidx/appcompat/widget/e;->h:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 2

    iget v0, p0, Landroidx/appcompat/widget/e;->e:I

    iget-object v1, p0, Landroidx/appcompat/widget/e;->h:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    return-void

    :sswitch_0
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    return-void

    :sswitch_1
    const-string p0, "animation"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lqe/k;

    iget-object p0, v1, Lqe/k;->o:Landroid/animation/ObjectAnimator;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/Animator;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/animation/Animator;->cancel()V

    :cond_0
    return-void

    :sswitch_2
    check-cast v1, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    const/4 p0, 0x0

    iput-object p0, v1, Landroidx/appcompat/widget/ActionBarOverlayLayout;->C:Landroid/view/ViewPropertyAnimator;

    const/4 p0, 0x0

    iput-boolean p0, v1, Landroidx/appcompat/widget/ActionBarOverlayLayout;->q:Z

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_2
        0xc -> :sswitch_1
        0xe -> :sswitch_0
    .end sparse-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 6

    iget v0, p0, Landroidx/appcompat/widget/e;->e:I

    const-string v1, "animation"

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget-object v5, p0, Landroidx/appcompat/widget/e;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    return-void

    :pswitch_1
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    check-cast v5, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    invoke-virtual {v5}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->a()V

    return-void

    :pswitch_2
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {v5}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->l()V

    invoke-virtual {v5}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    instance-of p1, p0, Landroid/graphics/drawable/LayerDrawable;

    if-eqz p1, :cond_0

    move-object v4, p0

    check-cast v4, Landroid/graphics/drawable/LayerDrawable;

    :cond_0
    if-eqz v4, :cond_1

    new-instance p0, Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-direct {p0, v3, v3, p1, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v4, p0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :cond_1
    return-void

    :pswitch_3
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lqe/k;

    iget-object p0, v5, Lqe/k;->o:Landroid/animation/ObjectAnimator;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/animation/Animator;->end()V

    :cond_2
    return-void

    :pswitch_4
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, v5

    check-cast v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const-string p0, "launch task by swipe down"

    invoke-static {v0, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xe

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;ZZLjava/lang/Runnable;Landroid/animation/AnimatorSet;I)V

    return-void

    :pswitch_5
    check-cast v5, Lcom/google/android/material/transformation/ExpandableTransformationBehavior;

    iput-object v4, v5, Lcom/google/android/material/transformation/ExpandableTransformationBehavior;->b:Landroid/animation/AnimatorSet;

    return-void

    :pswitch_6
    check-cast v5, La7/i;

    invoke-virtual {v5}, La7/m;->q()V

    iget-object p0, v5, La7/i;->o:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :pswitch_7
    check-cast v5, Lw8/h0;

    iget-object p0, v5, Lw8/h0;->c:Ljava/lang/Object;

    check-cast p0, Landroid/animation/ValueAnimator;

    if-ne p0, p1, :cond_3

    iput-object v4, v5, Lw8/h0;->c:Ljava/lang/Object;

    :cond_3
    return-void

    :pswitch_8
    invoke-static {v5}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v4

    :pswitch_9
    check-cast v5, Lcom/google/android/material/behavior/HideBottomViewOnScrollBehavior;

    iput-object v4, v5, Lcom/google/android/material/behavior/HideBottomViewOnScrollBehavior;->d:Landroid/view/ViewPropertyAnimator;

    return-void

    :pswitch_a
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    check-cast v5, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;

    iget-object p0, v5, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->K:Landroid/view/View;

    if-eqz p0, :cond_4

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    :cond_4
    iget-object p0, v5, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->T:Landroid/view/WindowInsetsAnimationController;

    if-eqz p0, :cond_5

    invoke-interface {p0, v2}, Landroid/view/WindowInsetsAnimationController;->finish(Z)V

    :cond_5
    return-void

    :pswitch_b
    new-instance p0, Ljava/util/ArrayList;

    check-cast v5, Ls3/b;

    iget-object p1, v5, Ls3/b;->k:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_0
    if-ge v3, p1, :cond_7

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll6/a;

    iget-object v0, v0, Ll6/a;->b:Ll6/c;

    iget-object v0, v0, Ll6/c;->u:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_6

    invoke-static {v5, v0}, Ls0/b;->h(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;)V

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_7
    return-void

    :pswitch_c
    check-cast v5, Lr3/r;

    invoke-virtual {v5}, Lr3/r;->n()V

    invoke-virtual {p1, p0}, Landroid/animation/Animator;->removeListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    :pswitch_d
    check-cast v5, Landroidx/recyclerview/widget/x2;

    iget-boolean p0, v5, Landroidx/recyclerview/widget/x2;->y:Z

    xor-int/2addr p0, v2

    iput-boolean p0, v5, Landroidx/recyclerview/widget/x2;->y:Z

    return-void

    :pswitch_e
    check-cast v5, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    iput-object v4, v5, Landroidx/appcompat/widget/ActionBarOverlayLayout;->C:Landroid/view/ViewPropertyAnimator;

    iput-boolean v3, v5, Landroidx/appcompat/widget/ActionBarOverlayLayout;->q:Z

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 5

    iget v0, p0, Landroidx/appcompat/widget/e;->e:I

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/appcompat/widget/e;->h:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    return-void

    :sswitch_0
    const-string p0, "animation"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lqe/k;

    const-string p0, "dismiss animation start"

    invoke-static {v2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :sswitch_1
    invoke-static {v2}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v1

    :sswitch_2
    invoke-static {v2}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v1

    :sswitch_3
    new-instance p0, Ljava/util/ArrayList;

    check-cast v2, Ls3/b;

    iget-object p1, v2, Ls3/b;->k:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ll6/a;

    iget-object v1, v1, Ll6/a;->b:Ll6/c;

    iget-object v3, v1, Ll6/c;->u:Landroid/content/res/ColorStateList;

    if-eqz v3, :cond_0

    iget-object v1, v1, Ll6/c;->y:[I

    invoke-virtual {v3}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v4

    invoke-virtual {v3, v1, v4}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v1

    invoke-static {v2, v1}, Ls0/b;->g(Landroid/graphics/drawable/Drawable;I)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_3
        0x6 -> :sswitch_2
        0x7 -> :sswitch_1
        0xc -> :sswitch_0
    .end sparse-switch
.end method
