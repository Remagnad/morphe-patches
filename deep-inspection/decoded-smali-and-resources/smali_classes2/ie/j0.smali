.class public Lie/j0;
.super Lie/f;
.source "SourceFile"


# static fields
.field public static final synthetic A:I


# instance fields
.field public v:F

.field public w:I

.field public final x:Ljava/util/ArrayList;

.field public final y:Ljava/util/ArrayList;

.field public z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lie/f;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    iput p1, p0, Lie/j0;->w:I

    const/4 p1, 0x2

    new-array p2, p1, [Landroid/view/View;

    const/4 v0, 0x0

    const/4 v1, 0x0

    aput-object v1, p2, v0

    const/4 v2, 0x1

    aput-object v1, p2, v2

    invoke-static {p2}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p2

    iput-object p2, p0, Lie/j0;->x:Ljava/util/ArrayList;

    new-array p1, p1, [Landroid/view/View;

    aput-object v1, p1, v0

    aput-object v1, p1, v2

    invoke-static {p1}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lie/j0;->y:Ljava/util/ArrayList;

    return-void
.end method

.method public static final synthetic B(Lie/j0;I)V
    .locals 0

    invoke-direct {p0, p1}, Lie/j0;->setOutSideMargin(I)V

    return-void
.end method

.method private final getCurrentTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;
    .locals 2

    invoke-virtual {p0}, Lie/f;->getCurrentAdapterPosition()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForLayoutPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    instance-of v1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    if-eqz v1, :cond_1

    move-object v0, p0

    check-cast v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    :cond_1
    return-object v0
.end method

.method private final setOutSideMargin(I)V
    .locals 0

    iput p1, p0, Lie/j0;->z:I

    return-void
.end method


# virtual methods
.method public final A(II)V
    .locals 3

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroidx/recyclerview/widget/k1;->notifyItemRangeChanged(II)V

    :cond_0
    if-ge p2, p1, :cond_1

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :goto_0
    return-void
.end method

.method public C(II)Landroid/animation/AnimatorSet;
    .locals 7

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v1, 0x1

    add-int/2addr p1, v1

    const/4 v2, 0x0

    if-ne p2, p1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v2

    :goto_0
    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v3

    new-instance v4, Ljc/r1;

    invoke-direct {v4, p2, v1, p0}, Ljc/r1;-><init>(IILjava/lang/Object;)V

    invoke-static {v3, v4}, Lcn/m;->B0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p2

    new-instance v3, Lcn/f;

    invoke-direct {v3, p2}, Lcn/f;-><init>(Lcn/g;)V

    :goto_1
    invoke-virtual {v3}, Lcn/f;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {v3}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    sget-object v4, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v5, v1, [F

    const/4 v6, 0x0

    aput v6, v5, v2

    invoke-static {p2, v4, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    new-instance v4, Lie/d0;

    invoke-direct {v4, p2, v2}, Lie/d0;-><init>(Landroid/view/View;I)V

    invoke-virtual {v0, v4}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0702cf

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    int-to-float v4, v4

    xor-int/lit8 v5, p1, 0x1

    iget-boolean v6, p0, Lie/f;->t:Z

    xor-int/2addr v5, v6

    if-eqz v5, :cond_1

    const/4 v5, -0x1

    int-to-float v5, v5

    mul-float/2addr v4, v5

    :cond_1
    sget-object v5, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    new-array v6, v1, [F

    aput v4, v6, v2

    invoke-static {p2, v5, v6}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    const-wide/16 v4, 0x258

    invoke-virtual {v0, v4, v5}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    sget-object p2, Lje/b;->c:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, p2}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    goto :goto_1

    :cond_2
    return-object v0
.end method

.method public D(F)V
    .locals 5

    invoke-virtual {p0}, Lie/f;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneScale()Landroid/graphics/PointF;

    move-result-object v1

    iget v1, v1, Landroid/graphics/PointF;->x:F

    const/high16 v2, 0x3f800000    # 1.0f

    div-float v1, v2, v1

    const/4 v3, 0x2

    int-to-float v3, v3

    mul-float/2addr v3, v1

    iget v4, p0, Lie/j0;->v:F

    mul-float/2addr v3, v4

    sub-float/2addr v1, v2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneCoordinate()Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getPageSpacing()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v2, v0

    mul-float/2addr v2, v1

    add-float/2addr v2, v3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    mul-float/2addr v2, p1

    if-eqz v0, :cond_1

    const/4 v1, -0x1

    :cond_1
    int-to-float p1, v1

    mul-float/2addr v2, p1

    invoke-virtual {p0}, Lie/j0;->getNextSideViews()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    neg-float v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lie/j0;->getPrevSideViews()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {p1, v2}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_2

    :cond_5
    return-void
.end method

.method public final a(Landroid/view/View;)V
    .locals 6

    const-string v0, "targetView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lie/f;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getCurveEffectScale()F

    move-result v1

    mul-float/2addr v1, v0

    const/4 v0, 0x2

    int-to-float v0, v0

    div-float/2addr v1, v0

    iput v1, p0, Lie/j0;->v:F

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p1

    iput p1, p0, Lie/j0;->w:I

    invoke-virtual {p0}, Lie/j0;->getNextSideViews()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v4, v1, 0x1

    if-ltz v1, :cond_1

    check-cast v2, Landroid/view/View;

    invoke-virtual {p0}, Lie/j0;->getNextSideViews()Ljava/util/List;

    move-result-object v2

    iget v5, p0, Lie/j0;->w:I

    add-int/2addr v5, v1

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {p0, v5}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForLayoutPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v5

    if-eqz v5, :cond_0

    iget-object v3, v5, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    :cond_0
    invoke-interface {v2, v1, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move v1, v4

    goto :goto_0

    :cond_1
    invoke-static {}, Luh/a;->k0()V

    throw v3

    :cond_2
    invoke-virtual {p0}, Lie/j0;->getPrevSideViews()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v0, 0x1

    if-ltz v0, :cond_4

    check-cast v1, Landroid/view/View;

    invoke-virtual {p0}, Lie/j0;->getPrevSideViews()Ljava/util/List;

    move-result-object v1

    iget v4, p0, Lie/j0;->w:I

    sub-int/2addr v4, v0

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {p0, v4}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForLayoutPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v4

    if-eqz v4, :cond_3

    iget-object v4, v4, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    goto :goto_2

    :cond_3
    move-object v4, v3

    :goto_2
    invoke-interface {v1, v0, v4}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move v0, v2

    goto :goto_1

    :cond_4
    invoke-static {}, Luh/a;->k0()V

    throw v3

    :cond_5
    return-void
.end method

.method public b(F)V
    .locals 10

    invoke-virtual {p0}, Lie/f;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v1

    invoke-virtual {v1}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskView"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneFullyScale()Landroid/graphics/PointF;

    move-result-object v3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneCoordinate()Landroid/graphics/RectF;

    move-result-object v4

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneTopMargin()I

    move-result v5

    const-string v6, "fullyScale"

    invoke-static {v3, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "sceneCoordinate"

    invoke-static {v4, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v6, v3, Landroid/graphics/PointF;->x:F

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v6, v7

    invoke-virtual {v2}, Landroid/view/View;->getPivotX()F

    move-result v8

    mul-float/2addr v8, v6

    iget v6, v4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v8, v6

    iget v6, v3, Landroid/graphics/PointF;->y:F

    sub-float/2addr v6, v7

    invoke-virtual {v2}, Landroid/view/View;->getPivotY()F

    move-result v9

    int-to-float v5, v5

    sub-float/2addr v9, v5

    mul-float/2addr v9, v6

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v9, v4

    sget-object v4, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    const/4 v5, 0x0

    invoke-virtual {v4, p1, v5, v8}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result v6

    invoke-virtual {v2, v6}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v4, p1, v5, v9}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/view/View;->setTranslationY(F)V

    new-instance v5, Landroid/graphics/PointF;

    invoke-direct {v5, v7, v7}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v4, p1, v5, v3}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FLandroid/graphics/PointF;Landroid/graphics/PointF;)Lmm/f;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setLaunchScale(Lmm/f;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lie/j0;->D(F)V

    return-void
.end method

.method public final c(Z)V
    .locals 1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lie/f;->getCurrentAdapterPosition()I

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lie/j0;->f(II)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_0
    new-instance p1, Lcom/honeyspace/ui/common/widget/a;

    const/16 v0, 0xc

    invoke-direct {p1, v0, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1
    const/4 p1, 0x1

    invoke-static {p0, p1, p1}, Lie/f;->j(Lie/f;II)V

    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 6

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getFocusedChild()Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const/16 v1, 0x3d

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-eq v0, v1, :cond_0

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v2, 0x0

    const/16 v3, 0x13

    const/4 v4, 0x1

    if-eq v0, v3, :cond_b

    const/16 v3, 0x14

    if-eq v0, v3, :cond_7

    if-eq v0, v1, :cond_1

    goto/16 :goto_4

    :cond_1
    new-instance v0, Lkotlin/jvm/internal/x;

    invoke-direct {v0}, Lkotlin/jvm/internal/x;-><init>()V

    invoke-virtual {p0}, Lie/f;->getCurrentAdapterPosition()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result p1

    const/4 v3, -0x1

    if-eqz p1, :cond_2

    move p1, v3

    goto :goto_0

    :cond_2
    move p1, v4

    :goto_0
    add-int/2addr v1, p1

    iput v1, v0, Lkotlin/jvm/internal/x;->e:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, v0, Lkotlin/jvm/internal/x;->e:I

    invoke-virtual {p1}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result v5

    add-int/2addr v5, v1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result p1

    rem-int/2addr v5, p1

    iput v5, v0, Lkotlin/jvm/internal/x;->e:I

    :cond_4
    iget p1, v0, Lkotlin/jvm/internal/x;->e:I

    if-nez p1, :cond_5

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p1

    instance-of p1, p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p1

    const-string v1, "null cannot be cast to non-null type androidx.recyclerview.widget.LinearLayoutManager"

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1, v2, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;->k1(II)V

    new-instance p1, Lie/c0;

    invoke-direct {p1, v2, p0, v0}, Lie/c0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    :cond_5
    iget p1, v0, Lkotlin/jvm/internal/x;->e:I

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForLayoutPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    if-eqz p0, :cond_6

    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_6
    :goto_1
    return v4

    :cond_7
    invoke-direct {p0}, Lie/j0;->getCurrentTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/view/View;->hasFocus()Z

    move-result p1

    goto :goto_2

    :cond_8
    move p1, v2

    :goto_2
    if-eqz p1, :cond_a

    invoke-direct {p0}, Lie/j0;->getCurrentTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object p0

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_9
    return v4

    :cond_a
    return v2

    :cond_b
    invoke-direct {p0}, Lie/j0;->getCurrentTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object p1

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object p1

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Landroid/view/View;->hasFocus()Z

    move-result p1

    goto :goto_3

    :cond_c
    move p1, v2

    :goto_3
    if-nez p1, :cond_e

    invoke-direct {p0}, Lie/j0;->getCurrentTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object p0

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object p0

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_d
    return v4

    :cond_e
    return v2

    :cond_f
    :goto_4
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public f(II)Z
    .locals 1

    add-int/lit8 p0, p1, -0x1

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    if-lt p2, p0, :cond_0

    const/4 p0, 0x1

    add-int/2addr p1, p0

    if-gt p2, p1, :cond_0

    move v0, p0

    :cond_0
    return v0
.end method

.method public getEnterAnimPrepareTaskCount()I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method

.method public getFirstBindingCompleteTaskCount()I
    .locals 0

    const/4 p0, 0x3

    return p0
.end method

.method public getNextSideViews()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lie/j0;->x:Ljava/util/ArrayList;

    return-object p0
.end method

.method public getPrevSideViews()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lie/j0;->y:Ljava/util/ArrayList;

    return-object p0
.end method

.method public k(ZLum/a;)Landroid/animation/AnimatorSet;
    .locals 10

    const-string v0, "endCallback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForLayoutPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForLayoutPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v4

    if-eqz v4, :cond_1

    iget-object v4, v4, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    goto :goto_1

    :cond_1
    move-object v4, v2

    :goto_1
    sget-object v5, Lre/b;->f:Lre/b;

    if-eqz v5, :cond_b

    iget v5, v5, Lre/b;->c:I

    int-to-float v5, v5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f0900b1

    invoke-virtual {v6, v7, v3, v3}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v6

    mul-float/2addr v6, v5

    iget-boolean v5, p0, Lie/f;->t:Z

    if-eqz v1, :cond_3

    if-eqz v5, :cond_2

    move v7, v6

    goto :goto_2

    :cond_2
    neg-float v7, v6

    :goto_2
    invoke-virtual {p0, v1, v7}, Lie/f;->r(Landroid/view/View;F)V

    :cond_3
    if-eqz v4, :cond_5

    if-eqz v5, :cond_4

    goto :goto_3

    :cond_4
    neg-float v6, v6

    :goto_3
    invoke-virtual {p0, v4, v6}, Lie/f;->r(Landroid/view/View;F)V

    :cond_5
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    invoke-virtual {p0, v1}, Lie/f;->setEnteringAnimatorSet(Landroid/animation/AnimatorSet;)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForLayoutPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, v0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    move-object v6, v0

    goto :goto_4

    :cond_6
    move-object v6, v2

    :goto_4
    invoke-virtual {p0, v3}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForLayoutPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v0

    if-eqz v0, :cond_7

    iget-object v2, v0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    :cond_7
    move-object v7, v2

    if-eqz v6, :cond_8

    invoke-virtual {p0}, Lie/f;->getEnteringAnimatorSet()Landroid/animation/AnimatorSet;

    move-result-object v0

    invoke-static {v6}, Lie/f;->h(Landroid/view/View;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    const-wide/16 v2, 0x140

    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :cond_8
    if-eqz v7, :cond_9

    invoke-virtual {p0}, Lie/f;->getEnteringAnimatorSet()Landroid/animation/AnimatorSet;

    move-result-object v0

    invoke-static {v7}, Lie/f;->h(Landroid/view/View;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    const-wide/16 v2, 0xdc

    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :cond_9
    if-nez v6, :cond_a

    if-nez v7, :cond_a

    invoke-virtual {p0}, Lie/f;->getEnteringAnimatorSet()Landroid/animation/AnimatorSet;

    move-result-object v0

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-static {p0, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    const-string v2, "ofFloat(this, View.ALPHA, 0f, 1f)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :cond_a
    invoke-virtual {p0}, Lie/f;->getEnteringAnimatorSet()Landroid/animation/AnimatorSet;

    move-result-object v0

    sget-object v1, Lje/b;->b:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {p0}, Lie/f;->getEnteringAnimatorSet()Landroid/animation/AnimatorSet;

    move-result-object v0

    new-instance v1, Lie/e0;

    move-object v4, v1

    move-object v5, p0

    move-object v8, p2

    move v9, p1

    invoke-direct/range {v4 .. v9}, Lie/e0;-><init>(Lie/j0;Landroid/view/View;Landroid/view/View;Lum/a;Z)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p0}, Lie/f;->getEnteringAnimatorSet()Landroid/animation/AnimatorSet;

    move-result-object p0

    return-object p0

    :cond_b
    const-string p0, "instance"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final n(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)Z
    .locals 1

    const-string v0, "taskView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lie/f;->getCurrentAdapterPosition()I

    move-result v0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public onAttachedToWindow()V
    .locals 3

    invoke-super {p0}, Landroidx/recyclerview/widget/RecyclerView;->onAttachedToWindow()V

    iget v0, p0, Lie/j0;->z:I

    neg-int v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void
.end method

.method public final p(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V
    .locals 6

    invoke-super {p0, p1}, Lie/f;->p(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    invoke-virtual {p0}, Lie/f;->getCurrentAdapterPosition()I

    move-result v0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "launchTask() => current: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", launchTask: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lie/j0;->f(II)Z

    move-result v2

    if-eqz v2, :cond_1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getScrollState()I

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "side task launch case"

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lie/j0;->C(II)Landroid/animation/AnimatorSet;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    move-object v4, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x7

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;ZZLjava/lang/Runnable;Landroid/animation/AnimatorSet;I)V

    :cond_1
    return-void
.end method

.method public final performAccessibilityAction(ILandroid/os/Bundle;)Z
    .locals 1

    const/16 v0, 0x1000

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lie/f;->getCurrentAdapterPosition()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method public s(I)Z
    .locals 3

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p0

    instance-of v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v0, :cond_0

    check-cast p0, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->X0(IIZZ)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_2

    const/4 v1, -0x1

    goto :goto_1

    :cond_2
    invoke-static {v1}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v1

    :goto_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->U0()I

    move-result p0

    if-gt p1, p0, :cond_3

    if-ge p1, v1, :cond_4

    :cond_3
    move v0, v2

    :cond_4
    return v0
.end method

.method public smoothScrollToPosition(I)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lie/i0;

    invoke-direct {v1, p1, p0, v0}, Lie/i0;-><init>(ILie/j0;Landroid/content/Context;)V

    iput p1, v1, Landroidx/recyclerview/widget/u0;->a:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/x1;->H0(Landroidx/recyclerview/widget/u0;)V

    :cond_0
    return-void
.end method

.method public t(Landroid/content/Context;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Lne/c;

    new-instance v0, Lie/f0;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lie/f0;-><init>(ILjava/lang/Object;)V

    invoke-direct {p1, p0, v0}, Lne/c;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lie/f0;)V

    iget-object v0, p1, Lne/a;->i:Lc6/a;

    iget-object v1, v0, Lc6/a;->c:Ljava/lang/Object;

    check-cast v1, Lne/f;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lne/f;->w:Z

    iget-object v0, v0, Lc6/a;->d:Ljava/lang/Object;

    check-cast v0, Lne/f;

    iput-boolean v2, v0, Lne/f;->w:Z

    invoke-virtual {p0, p1}, Lie/f;->setSnapScrollHelper(Lne/a;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/t1;)V

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lie/f;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    new-instance v2, Lie/g0;

    invoke-direct {v2, p1}, Lie/g0;-><init>(Ljava/lang/ref/WeakReference;)V

    invoke-virtual {v0, v1, p0, v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->collectRecentStyleChange(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Lum/c;)V

    return-void
.end method

.method public final v()V
    .locals 7

    invoke-virtual {p0}, Lie/f;->getTouchController()Lqe/p;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "reset"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lqe/p;->q:Lqe/k;

    const/4 v1, -0x1

    iput v1, v0, Lqe/k;->s:I

    iput v1, v0, Lqe/k;->t:I

    iput v1, v0, Lqe/k;->u:I

    iput v1, v0, Lqe/k;->v:I

    iput v1, v0, Lqe/k;->w:I

    iput v1, v0, Lqe/k;->r:I

    iget-object v0, p0, Lqe/p;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lqe/o;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lqe/o;-><init>(Lqe/p;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public final x()V
    .locals 1

    invoke-virtual {p0}, Lie/f;->getCurrentAdapterPosition()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    return-void
.end method

.method public final y()V
    .locals 1

    invoke-virtual {p0}, Lie/f;->getCurrentAdapterPosition()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    return-void
.end method
