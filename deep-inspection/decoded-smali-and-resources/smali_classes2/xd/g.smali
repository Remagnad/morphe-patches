.class public final Lxd/g;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

.field public final synthetic h:I

.field public final synthetic i:I

.field public final synthetic j:Landroid/view/View;

.field public final synthetic k:I

.field public final synthetic l:J


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;IILandroid/view/View;IJLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxd/g;->e:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    iput p2, p0, Lxd/g;->h:I

    iput p3, p0, Lxd/g;->i:I

    iput-object p4, p0, Lxd/g;->j:Landroid/view/View;

    iput p5, p0, Lxd/g;->k:I

    iput-wide p6, p0, Lxd/g;->l:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9

    new-instance p1, Lxd/g;

    iget-object v1, p0, Lxd/g;->e:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    iget v2, p0, Lxd/g;->h:I

    iget v3, p0, Lxd/g;->i:I

    iget-object v4, p0, Lxd/g;->j:Landroid/view/View;

    iget v5, p0, Lxd/g;->k:I

    iget-wide v6, p0, Lxd/g;->l:J

    move-object v0, p1

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lxd/g;-><init>(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;IILandroid/view/View;IJLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxd/g;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxd/g;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxd/g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lxd/g;->e:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    invoke-static {p1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->c(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;)F

    move-result v0

    invoke-static {p1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->d(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;)F

    move-result v1

    iget v2, p1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->p:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    iget v2, p0, Lxd/g;->i:I

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    goto :goto_0

    :cond_0
    iget v2, p0, Lxd/g;->h:I

    :goto_0
    int-to-float v4, v2

    mul-float v5, v1, v4

    div-float/2addr v5, v0

    if-lez v2, :cond_1

    invoke-static {v1, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    goto :goto_1

    :cond_1
    neg-float v1, v1

    invoke-static {v1, v5}, Ljava/lang/Math;->max(FF)F

    move-result v1

    :goto_1
    invoke-static {p1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->e(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;)F

    move-result v2

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v6, v2, v5

    mul-float/2addr v6, v4

    div-float/2addr v6, v0

    add-float/2addr v6, v5

    invoke-static {v6, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v2, p1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->p:I

    iget-object v4, p0, Lxd/g;->j:Landroid/view/View;

    if-ne v2, v3, :cond_3

    if-nez v4, :cond_2

    goto :goto_2

    :cond_2
    neg-float v1, v1

    invoke-virtual {v4, v1}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_2

    :cond_3
    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v4, v1}, Landroid/view/View;->setTranslationX(F)V

    :goto_2
    if-nez v4, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v4, v0}, Landroid/view/View;->setScaleX(F)V

    :goto_3
    if-nez v4, :cond_6

    goto :goto_4

    :cond_6
    const/high16 v0, 0x447a0000    # 1000.0f

    invoke-virtual {v4, v0}, Landroid/view/View;->setTranslationZ(F)V

    :goto_4
    iget v0, p0, Lxd/g;->k:I

    if-ne v0, v3, :cond_d

    iget-wide v0, p0, Lxd/g;->l:J

    const-wide/16 v6, 0x0

    cmp-long p0, v0, v6

    if-nez p0, :cond_8

    iget-object p0, p1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->o:Landroid/animation/AnimatorSet;

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_7
    const/4 p0, 0x0

    iput-object p0, p1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->o:Landroid/animation/AnimatorSet;

    goto :goto_7

    :cond_8
    if-eqz v4, :cond_d

    iget-object p0, p1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->o:Landroid/animation/AnimatorSet;

    if-nez p0, :cond_d

    new-array p0, v3, [F

    const/4 v0, 0x0

    aput v5, p0, v0

    const-string v1, "scaleX"

    invoke-static {v4, v1, p0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v1, p1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->o:Landroid/animation/AnimatorSet;

    iget-object v1, p1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->o:Landroid/animation/AnimatorSet;

    if-eqz v1, :cond_9

    new-array v2, v3, [Landroid/animation/Animator;

    aput-object p0, v2, v0

    invoke-virtual {v1, v2}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    :cond_9
    iget-object p0, p1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->o:Landroid/animation/AnimatorSet;

    if-nez p0, :cond_a

    goto :goto_5

    :cond_a
    const-wide/16 v0, 0x1f4

    invoke-virtual {p0, v0, v1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    :goto_5
    iget-object p0, p1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->o:Landroid/animation/AnimatorSet;

    if-nez p0, :cond_b

    goto :goto_6

    :cond_b
    const v0, 0x3e2e147b    # 0.17f

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v0, v0, v1, v5}, La1/a;->b(FFFF)Landroid/view/animation/PathInterpolator;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    :goto_6
    iget-object p0, p1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->o:Landroid/animation/AnimatorSet;

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->start()V

    :cond_c
    invoke-virtual {v4, v5}, Landroid/view/View;->setScaleY(F)V

    :cond_d
    :goto_7
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
