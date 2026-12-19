.class public final Lal/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final synthetic h:I


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

.field public c:Ldl/c;

.field public d:F

.field public e:F

.field public f:I

.field public g:Landroid/animation/ValueAnimator;


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    invoke-static {}, Lhi/a;->P0()Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lal/b;->a:Landroid/content/Context;

    return-void
.end method

.method public static f(Lcl/d;F)V
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v2, v1, p1

    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr p1, v2

    sub-float/2addr v1, p1

    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V

    return-void
.end method


# virtual methods
.method public final a(FI)V
    .locals 5

    iget-object v0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    iget-object v0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/Animator;->removeAllListeners()V

    const/4 v0, 0x0

    iput-object v0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    :cond_0
    int-to-float v0, p2

    cmpl-float v1, p1, v0

    iget-object v2, p0, Lal/b;->a:Landroid/content/Context;

    const-string v3, "Edge.CocktailPanelSlider"

    const/4 v4, 0x0

    if-nez v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "animateSlide: indexes are sticked "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v2}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object p1

    invoke-virtual {p1, v4}, Lwk/j;->g(Z)V

    iget-object p0, p0, Lal/b;->c:Ldl/c;

    invoke-virtual {p0, p2}, Ldl/c;->a(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ldl/c;->d(I)Lcl/d;

    move-result-object p0

    invoke-static {v2}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object p1

    invoke-virtual {p1, p0}, Lwk/j;->h(Lcl/d;)V

    return-void

    :cond_1
    const/4 v1, 0x2

    new-array v1, v1, [F

    aput p1, v1, v4

    const/4 v4, 0x1

    aput v0, v1, v4

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    invoke-static {v2}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object v0

    invoke-virtual {v0, v4}, Lwk/j;->g(Z)V

    iget-object v0, p0, Lal/b;->c:Ldl/c;

    invoke-virtual {v0, p2}, Ldl/c;->a(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ldl/c;->d(I)Lcl/d;

    move-result-object v0

    invoke-static {v2}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lwk/j;->h(Lcl/d;)V

    iget-object v0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    new-instance v1, La7/g;

    const/16 v2, 0xd

    invoke-direct {v1, v2, p0}, La7/g;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-object v0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    new-instance v1, Lal/a;

    invoke-direct {v1, p0, p2}, Lal/a;-><init>(Lal/b;I)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object v0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    sget-object v1, Lhk/u;->b:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x14a

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object p0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "setSliderIndex: anim "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " -> "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final b()V
    .locals 1

    iget-object v0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    iget-object v0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/Animator;->removeAllListeners()V

    const/4 v0, 0x0

    iput-object v0, p0, Lal/b;->g:Landroid/animation/ValueAnimator;

    :cond_0
    return-void
.end method

.method public final c(Lcl/d;)I
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    goto :goto_0

    :cond_0
    sget p1, Lcl/d;->y:I

    :goto_0
    iget-object p0, p0, Lal/b;->a:Landroid/content/Context;

    invoke-static {p0}, Lhk/j;->g(Landroid/content/Context;)I

    move-result p0

    add-int/2addr p0, p1

    return p0
.end method

.method public final d(Lcl/d;F)V
    .locals 2

    invoke-virtual {p1}, Lcl/d;->k()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const v0, 0x3f19999a    # 0.6f

    cmpl-float v0, p2, v0

    iget-object p0, p0, Lal/b;->a:Landroid/content/Context;

    if-ltz v0, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p2, v0, p2

    const v1, 0x3ecccccc    # 0.39999998f

    div-float/2addr p2, v1

    sub-float/2addr v0, p2

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p2

    invoke-virtual {p2, p1, v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setPartialBlurAlpha(Lcl/d;F)V

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->isVisibleFullBlurBg()Z

    move-result p2

    if-nez p2, :cond_2

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p0

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setPartialBlurBg(Lcl/d;Z)V

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setPartialBlurBg(Lcl/d;Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final e(F)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lal/b;->c:Ldl/c;

    const-string v3, "Edge.CocktailPanelSlider"

    if-eqz v2, :cond_30

    iget-object v4, v0, Lal/b;->b:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    if-nez v4, :cond_0

    goto/16 :goto_14

    :cond_0
    iget v4, v0, Lal/b;->d:F

    cmpl-float v5, v4, v1

    if-nez v5, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "setSliderIndex: slide already on"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-virtual {v2, v4}, Ldl/c;->a(I)I

    move-result v2

    iget-object v4, v0, Lal/b;->c:Ldl/c;

    iget v5, v0, Lal/b;->d:F

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v5, v5

    invoke-virtual {v4, v5}, Ldl/c;->a(I)I

    move-result v4

    iput v1, v0, Lal/b;->d:F

    iget-object v5, v0, Lal/b;->c:Ldl/c;

    float-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v8, v8

    invoke-virtual {v5, v8}, Ldl/c;->a(I)I

    move-result v5

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    int-to-float v7, v6

    sub-float/2addr v1, v7

    iget-object v7, v0, Lal/b;->c:Ldl/c;

    invoke-virtual {v7, v6}, Ldl/c;->a(I)I

    move-result v6

    iget v7, v0, Lal/b;->e:F

    const/4 v8, 0x0

    cmpl-float v9, v7, v8

    const/4 v10, 0x1

    const/4 v11, -0x1

    if-nez v9, :cond_2

    iput v1, v0, Lal/b;->e:F

    goto :goto_1

    :cond_2
    cmpl-float v7, v1, v7

    if-lez v7, :cond_3

    move v7, v10

    goto :goto_0

    :cond_3
    move v7, v11

    :goto_0
    iput v7, v0, Lal/b;->f:I

    :goto_1
    iput v1, v0, Lal/b;->e:F

    const/16 v7, 0x8

    if-eq v4, v6, :cond_4

    if-eq v4, v5, :cond_4

    iget-object v9, v0, Lal/b;->c:Ldl/c;

    invoke-virtual {v9, v4}, Ldl/c;->d(I)Lcl/d;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_4
    if-eq v2, v6, :cond_5

    if-eq v2, v5, :cond_5

    iget-object v4, v0, Lal/b;->c:Ldl/c;

    invoke-virtual {v4, v2}, Ldl/c;->d(I)Lcl/d;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v2, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    iget-object v2, v0, Lal/b;->c:Ldl/c;

    invoke-virtual {v2, v5}, Ldl/c;->d(I)Lcl/d;

    move-result-object v2

    iget-object v4, v0, Lal/b;->c:Ldl/c;

    invoke-virtual {v4, v6}, Ldl/c;->d(I)Lcl/d;

    move-result-object v4

    const/4 v5, 0x0

    iget-object v6, v0, Lal/b;->a:Landroid/content/Context;

    const v9, 0x3f19999a    # 0.6f

    const/high16 v12, 0x3f800000    # 1.0f

    if-nez v4, :cond_6

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "setProgressedPrevProperty: null prevView at "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v3, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_4

    :cond_6
    iget-object v13, v0, Lal/b;->b:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_7

    iget-object v13, v0, Lal/b;->b:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v13, v4}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->addView(Landroid/view/View;)V

    :cond_7
    iget-object v13, v0, Lal/b;->b:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v13}, Landroid/view/View;->getLayoutDirection()I

    move-result v13

    if-nez v13, :cond_8

    move v13, v10

    goto :goto_2

    :cond_8
    move v13, v5

    :goto_2
    invoke-static {}, Lk9/a;->J()I

    move-result v14

    if-eqz v14, :cond_b

    if-eq v14, v10, :cond_9

    goto :goto_3

    :cond_9
    if-eqz v13, :cond_a

    invoke-static {v4, v1}, Lal/b;->f(Lcl/d;F)V

    goto :goto_3

    :cond_a
    invoke-virtual {v4, v8}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v4, v12}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v4, v12}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v4, v12}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {v0, v4}, Lal/b;->c(Lcl/d;)I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v1

    invoke-virtual {v4, v13}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v4, v12}, Landroid/view/View;->setElevation(F)V

    goto :goto_3

    :cond_b
    if-eqz v13, :cond_c

    invoke-virtual {v4, v8}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v4, v12}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v4, v12}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v4, v12}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {v0, v4}, Lal/b;->c(Lcl/d;)I

    move-result v13

    neg-int v13, v13

    int-to-float v13, v13

    mul-float/2addr v13, v1

    invoke-virtual {v4, v13}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v4, v12}, Landroid/view/View;->setElevation(F)V

    goto :goto_3

    :cond_c
    invoke-static {v4, v1}, Lal/b;->f(Lcl/d;F)V

    :goto_3
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4}, Lcl/d;->k()Z

    move-result v13

    if-eqz v13, :cond_d

    goto :goto_4

    :cond_d
    cmpl-float v13, v1, v9

    if-ltz v13, :cond_e

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v13

    invoke-virtual {v13, v4, v5}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setPartialBlurBg(Lcl/d;Z)V

    goto :goto_4

    :cond_e
    div-float v13, v1, v9

    sub-float v13, v12, v13

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v14

    invoke-virtual {v14, v4, v13}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setPartialBlurAlpha(Lcl/d;F)V

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v13

    invoke-virtual {v13}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->isVisibleFullBlurBg()Z

    move-result v13

    if-nez v13, :cond_f

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v13

    invoke-virtual {v13, v4, v10}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setPartialBlurBg(Lcl/d;Z)V

    :cond_f
    :goto_4
    const-string v13, "setAlphaSettingView"

    if-eqz v4, :cond_16

    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_16

    sget-object v1, Lk9/a;->m:Lzj/a;

    if-nez v1, :cond_10

    const-string v1, "getEdgePosition"

    invoke-static {v1}, Lk9/a;->u0(Ljava/lang/String;)V

    const/4 v1, 0x2

    goto :goto_5

    :cond_10
    invoke-interface {v1}, Lzj/a;->getUiState()I

    move-result v1

    :goto_5
    if-eq v1, v10, :cond_11

    const-string v1, "endProgressedFullBlur not full window"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    :cond_11
    invoke-virtual {v4}, Lcl/d;->k()Z

    move-result v1

    if-nez v1, :cond_13

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getFullBlurAlpha()F

    move-result v1

    cmpl-float v1, v1, v8

    if-eqz v1, :cond_13

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->removeFullBlurBg()V

    sget-object v1, Lk9/a;->m:Lzj/a;

    if-nez v1, :cond_12

    invoke-static {v13}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_6

    :cond_12
    invoke-interface {v1, v5}, Lzj/a;->setFullScreenNavigationBar(Z)V

    :goto_6
    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v1

    invoke-virtual {v1, v8}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setFullBlurAlpha(F)V

    goto :goto_7

    :cond_13
    invoke-virtual {v4}, Lcl/d;->k()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getFullBlurAlpha()F

    move-result v1

    cmpl-float v1, v1, v12

    if-eqz v1, :cond_14

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->updateFullBlurBackground()V

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v1

    invoke-virtual {v1, v12}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setFullBlurAlpha(F)V

    :cond_14
    :goto_7
    invoke-virtual {v0, v2, v12}, Lal/b;->d(Lcl/d;F)V

    invoke-virtual {v2}, Lcl/d;->getPanelWidth()I

    move-result v1

    invoke-static {v1}, Lk9/a;->p0(I)V

    invoke-static {v6}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object v1

    iget-boolean v1, v1, Lhk/a;->b:Z

    if-eqz v1, :cond_15

    invoke-static {v5}, Lk9/a;->s0(I)V

    goto :goto_8

    :cond_15
    invoke-static {v7}, Lk9/a;->s0(I)V

    :goto_8
    iput v5, v0, Lal/b;->f:I

    iput v8, v0, Lal/b;->e:F

    return-void

    :cond_16
    iget v14, v0, Lal/b;->f:I

    if-nez v14, :cond_17

    goto :goto_9

    :cond_17
    const/high16 v15, 0x40000000    # 2.0f

    const/high16 v16, 0x3f000000    # 0.5f

    if-ne v14, v10, :cond_1a

    cmpl-float v11, v1, v16

    if-ltz v11, :cond_18

    invoke-static {v7}, Lk9/a;->s0(I)V

    goto :goto_9

    :cond_18
    mul-float/2addr v15, v1

    sub-float v7, v12, v15

    sget-object v11, Lk9/a;->m:Lzj/a;

    if-nez v11, :cond_19

    invoke-static {v13}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_9

    :cond_19
    invoke-interface {v11, v7}, Lzj/a;->setAlphaSettingView(F)V

    goto :goto_9

    :cond_1a
    if-ne v14, v11, :cond_1d

    cmpl-float v11, v1, v16

    if-ltz v11, :cond_1c

    sub-float v7, v1, v16

    mul-float/2addr v7, v15

    sget-object v11, Lk9/a;->m:Lzj/a;

    if-nez v11, :cond_1b

    invoke-static {v13}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_9

    :cond_1b
    invoke-interface {v11, v7}, Lzj/a;->setAlphaSettingView(F)V

    goto :goto_9

    :cond_1c
    invoke-static {v7}, Lk9/a;->s0(I)V

    :cond_1d
    :goto_9
    if-nez v2, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "setProgressedPrevProperty: null nextView at "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_c

    :cond_1e
    iget-object v3, v0, Lal/b;->b:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1f

    iget-object v3, v0, Lal/b;->b:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v3, v2}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->addView(Landroid/view/View;)V

    :cond_1f
    iget-object v3, v0, Lal/b;->b:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutDirection()I

    move-result v3

    if-nez v3, :cond_20

    move v3, v10

    goto :goto_a

    :cond_20
    move v3, v5

    :goto_a
    invoke-static {}, Lk9/a;->J()I

    move-result v7

    const v11, 0x3f733333    # 0.95f

    const v14, 0x3d4ccccd    # 0.05f

    if-eqz v7, :cond_23

    if-eq v7, v10, :cond_21

    goto :goto_b

    :cond_21
    if-eqz v3, :cond_22

    invoke-virtual {v2, v8}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v2, v12}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v2, v12}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v2, v12}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {v0, v2}, Lal/b;->c(Lcl/d;)I

    move-result v3

    int-to-float v3, v3

    sub-float v7, v12, v1

    mul-float/2addr v7, v3

    invoke-virtual {v2, v7}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v2, v12}, Landroid/view/View;->setElevation(F)V

    goto :goto_b

    :cond_22
    invoke-virtual {v2, v8}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v2, v8}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    mul-float/2addr v14, v1

    add-float/2addr v14, v11

    invoke-virtual {v2, v14}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v2, v14}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {v2, v8}, Landroid/view/View;->setElevation(F)V

    goto :goto_b

    :cond_23
    if-eqz v3, :cond_24

    invoke-virtual {v2, v8}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v2, v8}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    mul-float/2addr v14, v1

    add-float/2addr v14, v11

    invoke-virtual {v2, v14}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v2, v14}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {v2, v8}, Landroid/view/View;->setElevation(F)V

    goto :goto_b

    :cond_24
    invoke-virtual {v2, v8}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v2, v12}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v2, v12}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v2, v12}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {v0, v2}, Lal/b;->c(Lcl/d;)I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    sub-float v7, v12, v1

    mul-float/2addr v7, v3

    invoke-virtual {v2, v7}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v2, v12}, Landroid/view/View;->setElevation(F)V

    :goto_b
    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0, v2, v1}, Lal/b;->d(Lcl/d;F)V

    :goto_c
    if-eqz v4, :cond_2f

    if-nez v2, :cond_25

    goto/16 :goto_13

    :cond_25
    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->isVisibleFullBlurBg()Z

    move-result v0

    invoke-virtual {v4}, Lcl/d;->k()Z

    move-result v3

    const v7, 0x3ecccccc    # 0.39999998f

    if-eqz v3, :cond_2a

    invoke-virtual {v2}, Lcl/d;->k()Z

    move-result v3

    if-nez v3, :cond_2a

    if-nez v0, :cond_27

    sub-float v3, v12, v1

    cmpl-float v3, v3, v9

    if-ltz v3, :cond_27

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setFullBlurBg()V

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_26

    invoke-static {v13}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_d

    :cond_26
    invoke-interface {v0, v10}, Lzj/a;->setFullScreenNavigationBar(Z)V

    :goto_d
    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-virtual {v0, v2, v5}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setPartialBlurBg(Lcl/d;Z)V

    goto :goto_f

    :cond_27
    if-eqz v0, :cond_29

    sub-float v0, v12, v1

    cmpg-float v0, v0, v9

    if-gez v0, :cond_29

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->removeFullBlurBg()V

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_28

    invoke-static {v13}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_e

    :cond_28
    invoke-interface {v0, v5}, Lzj/a;->setFullScreenNavigationBar(Z)V

    :goto_e
    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-virtual {v0, v2, v10}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setPartialBlurBg(Lcl/d;Z)V

    :cond_29
    :goto_f
    sub-float/2addr v12, v1

    sub-float/2addr v12, v9

    div-float/2addr v12, v7

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setFullBlurAlpha(F)V

    goto :goto_13

    :cond_2a
    invoke-virtual {v4}, Lcl/d;->k()Z

    move-result v3

    if-nez v3, :cond_2f

    invoke-virtual {v2}, Lcl/d;->k()Z

    move-result v2

    if-eqz v2, :cond_2f

    if-nez v0, :cond_2c

    cmpl-float v2, v1, v9

    if-ltz v2, :cond_2c

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setFullBlurBg()V

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_2b

    invoke-static {v13}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_10

    :cond_2b
    invoke-interface {v0, v10}, Lzj/a;->setFullScreenNavigationBar(Z)V

    :goto_10
    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setPartialBlurBg(Lcl/d;Z)V

    goto :goto_12

    :cond_2c
    if-eqz v0, :cond_2e

    cmpg-float v0, v1, v9

    if-gez v0, :cond_2e

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->removeFullBlurBg()V

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_2d

    invoke-static {v13}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_11

    :cond_2d
    invoke-interface {v0, v5}, Lzj/a;->setFullScreenNavigationBar(Z)V

    :goto_11
    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-virtual {v0, v4, v10}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setPartialBlurBg(Lcl/d;Z)V

    :cond_2e
    :goto_12
    sub-float/2addr v1, v9

    div-float/2addr v1, v7

    invoke-static {v6}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setFullBlurAlpha(F)V

    :cond_2f
    :goto_13
    return-void

    :cond_30
    :goto_14
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setSliderIndex: no slidable adapter="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lal/b;->c:Ldl/c;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " container="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lal/b;->b:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
