.class public final Landroidx/recyclerview/widget/a0;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public h:Z

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILandroid/view/ViewGroup;Z)V
    .locals 0

    .line 1
    iput p1, p0, Landroidx/recyclerview/widget/a0;->e:I

    iput-object p2, p0, Landroidx/recyclerview/widget/a0;->i:Ljava/lang/Object;

    iput-boolean p3, p0, Landroidx/recyclerview/widget/a0;->h:Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/c0;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Landroidx/recyclerview/widget/a0;->e:I

    .line 6
    iput-object p1, p0, Landroidx/recyclerview/widget/a0;->i:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    .line 7
    iput-boolean v0, p0, Landroidx/recyclerview/widget/a0;->h:Z

    return-void
.end method

.method public constructor <init>(Lqe/k;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Landroidx/recyclerview/widget/a0;->e:I

    .line 2
    iput-object p1, p0, Landroidx/recyclerview/widget/a0;->i:Ljava/lang/Object;

    .line 3
    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method public constructor <init>(ZLtb/b;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Landroidx/recyclerview/widget/a0;->e:I

    .line 4
    iput-boolean p1, p0, Landroidx/recyclerview/widget/a0;->h:Z

    iput-object p2, p0, Landroidx/recyclerview/widget/a0;->i:Ljava/lang/Object;

    .line 5
    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 6

    iget v0, p0, Landroidx/recyclerview/widget/a0;->e:I

    const/4 v1, 0x1

    sparse-switch v0, :sswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    return-void

    :sswitch_0
    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-boolean v1, p0, Landroidx/recyclerview/widget/a0;->h:Z

    iget-object p0, p0, Landroidx/recyclerview/widget/a0;->i:Ljava/lang/Object;

    check-cast p0, Lqe/k;

    iget-object p1, p0, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lqe/i;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lqe/i;-><init>(Lqe/k;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :sswitch_1
    iput-boolean v1, p0, Landroidx/recyclerview/widget/a0;->h:Z

    return-void

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_1
        0x4 -> :sswitch_0
    .end sparse-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 5

    iget v0, p0, Landroidx/recyclerview/widget/a0;->e:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "animation"

    iget-object v4, p0, Landroidx/recyclerview/widget/a0;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p0, p0, Landroidx/recyclerview/widget/a0;->h:Z

    if-nez p0, :cond_0

    check-cast v4, Ltb/b;

    invoke-virtual {v4, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void

    :pswitch_1
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p0, p0, Landroidx/recyclerview/widget/a0;->h:Z

    if-nez p0, :cond_1

    check-cast v4, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    const/16 p0, 0x8

    invoke-virtual {v4, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void

    :pswitch_2
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Leb/u1;

    const/4 p1, 0x0

    invoke-virtual {v4, p1}, Leb/u1;->setPaletteAnim(Landroid/animation/AnimatorSet;)V

    invoke-virtual {v4}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    iget-boolean v0, p0, Landroidx/recyclerview/widget/a0;->h:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusable(I)V

    :goto_0
    invoke-virtual {v4}, Leb/u1;->getColorButton()Landroid/widget/ImageView;

    move-result-object p1

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    iget-boolean p0, p0, Landroidx/recyclerview/widget/a0;->h:Z

    xor-int/lit8 p0, p0, 0x1

    invoke-virtual {p1, p0}, Landroid/view/View;->setFocusable(I)V

    :goto_1
    return-void

    :pswitch_3
    iget-boolean p1, p0, Landroidx/recyclerview/widget/a0;->h:Z

    if-eqz p1, :cond_4

    iput-boolean v2, p0, Landroidx/recyclerview/widget/a0;->h:Z

    goto :goto_2

    :cond_4
    check-cast v4, Landroidx/recyclerview/widget/c0;

    iget-object p0, v4, Landroidx/recyclerview/widget/c0;->z:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    cmpl-float p0, p0, v1

    if-nez p0, :cond_5

    iput v2, v4, Landroidx/recyclerview/widget/c0;->A:I

    invoke-virtual {v4, v2}, Landroidx/recyclerview/widget/c0;->l(I)V

    goto :goto_2

    :cond_5
    const/4 p0, 0x2

    iput p0, v4, Landroidx/recyclerview/widget/c0;->A:I

    iget-object p0, v4, Landroidx/recyclerview/widget/c0;->s:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_2
    return-void

    :goto_3
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lqe/k;

    iget-object p1, v4, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->invalidateItemDecorations()V

    iget-boolean p0, p0, Landroidx/recyclerview/widget/a0;->h:Z

    if-nez p0, :cond_6

    iget-object p0, v4, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v2, v2}, Landroidx/recyclerview/widget/RecyclerView;->fling(II)Z

    :cond_6
    invoke-virtual {v4}, Lqe/k;->f()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 3

    iget v0, p0, Landroidx/recyclerview/widget/a0;->e:I

    iget-object v1, p0, Landroidx/recyclerview/widget/a0;->i:Ljava/lang/Object;

    const-string v2, "animation"

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    return-void

    .line 1
    :pswitch_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    check-cast v1, Lqe/k;

    const-string p0, "launch cancel animation start"

    invoke-static {v1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    .line 3
    :pswitch_1
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    iget-boolean p0, p0, Landroidx/recyclerview/widget/a0;->h:Z

    if-eqz p0, :cond_0

    .line 5
    check-cast v1, Ltb/b;

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {v1, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;Z)V
    .locals 1

    iget v0, p0, Landroidx/recyclerview/widget/a0;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;Z)V

    return-void

    :pswitch_0
    const-string p2, "animation"

    .line 6
    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    iget-object p0, p0, Landroidx/recyclerview/widget/a0;->i:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method
