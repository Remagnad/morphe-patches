.class public final Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final synthetic q:I


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:Lmm/j;

.field public final i:Lmm/j;

.field public j:Landroid/view/View;

.field public k:Landroid/view/View;

.field public l:Landroid/view/View;

.field public m:F

.field public n:F

.field public final o:I

.field public p:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "TaskListContainerView"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->e:Ljava/lang/String;

    new-instance p2, Lie/a1;

    const/4 v0, 0x1

    invoke-direct {p2, p1, v0}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->h:Lmm/j;

    new-instance p2, Lie/a1;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->i:Lmm/j;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->o:I

    return-void
.end method

.method private final getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->i:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    return-object p0
.end method

.method private final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method


# virtual methods
.method public final a(Landroid/view/MotionEvent;)V
    .locals 8

    const-string v0, "ev"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const-string v5, "animateView"

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eq v0, v6, :cond_4

    const/4 p1, 0x3

    if-eq v0, p1, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-boolean p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->p:Z

    if-nez p1, :cond_1

    goto/16 :goto_3

    :cond_1
    iput-boolean v1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->p:Z

    new-array p1, v6, [F

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->l:Landroid/view/View;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v0

    aput v0, p1, v1

    aput v4, p1, v7

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    new-instance v0, Lie/y0;

    invoke-direct {v0, p0, v1}, Lie/y0;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;I)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Lie/z0;

    invoke-direct {v0, p0, v1}, Lie/z0;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;I)V

    invoke-virtual {p1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-array v0, v6, [F

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->l:Landroid/view/View;

    if-eqz v4, :cond_2

    invoke-static {v4}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v2

    aput v2, v0, v1

    aput v3, v0, v7

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    new-instance v2, Lie/y0;

    invoke-direct {v2, p0, v7}, Lie/y0;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;I)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v2, Lie/z0;

    invoke-direct {v2, p0, v7}, Lie/z0;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;I)V

    invoke-virtual {v0, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance p0, Landroid/animation/AnimatorSet;

    invoke-direct {p0}, Landroid/animation/AnimatorSet;-><init>()V

    new-array v2, v6, [Landroid/animation/Animator;

    aput-object p1, v2, v1

    aput-object v0, v2, v7

    invoke-virtual {p0, v2}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    sget-object p1, Lje/b;->i:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {p0, p1}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v0, 0x64

    invoke-virtual {p0, v0, v1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->start()V

    goto/16 :goto_3

    :cond_2
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->p:Z

    const-string v1, "recentsView"

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->m:F

    sub-float/2addr p1, v0

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->p:Z

    if-nez v0, :cond_5

    goto :goto_1

    :cond_5
    invoke-static {v4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    sget-object v0, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v0, p1, v4, v6}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->getProgress(FFF)F

    move-result v0

    iget v4, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->n:F

    int-to-float v6, v7

    sub-float/2addr v4, v6

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->l:Landroid/view/View;

    if-eqz v0, :cond_a

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->j:Landroid/view/View;

    if-eqz v4, :cond_9

    invoke-static {v0, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->l:Landroid/view/View;

    if-eqz v0, :cond_6

    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr p1, v1

    mul-float/2addr p1, v3

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_0

    :cond_6
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_7
    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->l:Landroid/view/View;

    if-eqz p0, :cond_8

    const p1, 0x3f333333    # 0.7f

    invoke-static {p1, v3}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->setScale(Landroid/view/View;F)V

    :goto_1
    return-void

    :cond_8
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_9
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_a
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->m:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->o:I

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_12

    iput-boolean v7, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->p:Z

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->k:Landroid/view/View;

    const-string v0, "emptyMessageView"

    if-eqz p1, :cond_10

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_d

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->k:Landroid/view/View;

    if-eqz p1, :cond_c

    goto :goto_2

    :cond_c
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_d
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->j:Landroid/view/View;

    if-eqz p1, :cond_f

    :goto_2
    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->l:Landroid/view/View;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getListSceneSize()Landroid/graphics/RectF;

    move-result-object p1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    div-float/2addr v1, p1

    cmpl-float p1, v0, v1

    if-lez p1, :cond_e

    move v0, v1

    :cond_e
    iput v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->n:F

    goto :goto_3

    :cond_f
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_10
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_11
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->m:F

    iput-boolean v1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->p:Z

    :cond_12
    :goto_3
    return-void
.end method

.method public final b(ZLde/a;IZILmm/f;)V
    .locals 3

    const-string v0, "clearAllContainer"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "clearAllTopMarginRatio"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    invoke-virtual {p0, p3, p5, p2}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->c(IILde/a;)V

    return-void

    :cond_0
    iget-object p1, p2, Lde/a;->h:Landroidx/constraintlayout/widget/Guideline;

    if-eqz p4, :cond_4

    sget-object p4, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p4}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p4

    iget-object p6, p6, Lmm/f;->e:Ljava/lang/Object;

    if-eqz p4, :cond_3

    move-object p4, p6

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->floatValue()F

    move-result p4

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr p4, v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070106

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v1

    sub-int/2addr v1, p5

    if-nez p5, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v1, v2

    :cond_1
    add-float/2addr p4, v0

    int-to-float v0, v1

    cmpl-float p4, p4, v0

    if-lez p4, :cond_2

    const/4 p4, 0x1

    goto :goto_0

    :cond_2
    const/4 p4, 0x0

    :goto_0
    if-eqz p4, :cond_3

    invoke-virtual {p0, p3, p5, p2}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->c(IILde/a;)V

    return-void

    :cond_3
    check-cast p6, Ljava/lang/Number;

    invoke-virtual {p6}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-virtual {p1, p0}, Landroidx/constraintlayout/widget/Guideline;->setGuidelinePercent(F)V

    return-void

    :cond_4
    iget-object p0, p6, Lmm/f;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-virtual {p1, p0}, Landroidx/constraintlayout/widget/Guideline;->setGuidelinePercent(F)V

    return-void
.end method

.method public final c(IILde/a;)V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v0

    sub-int/2addr v0, p2

    if-nez p2, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    sub-int v0, p2, v0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p2

    sub-int/2addr p2, p1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f070106

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    add-int/2addr p2, v0

    int-to-float p2, p2

    sub-float/2addr p2, p1

    const/4 v1, 0x2

    int-to-float v1, v1

    div-float/2addr p2, v1

    add-float v1, p2, p1

    int-to-float v0, v0

    cmpl-float v1, v1, v0

    if-lez v1, :cond_1

    sub-float p2, v0, p1

    :cond_1
    iget-object p1, p3, Lde/a;->h:Landroidx/constraintlayout/widget/Guideline;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p2, p0

    invoke-virtual {p1, p2}, Landroidx/constraintlayout/widget/Guideline;->setGuidelinePercent(F)V

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->e:Ljava/lang/String;

    return-object p0
.end method
