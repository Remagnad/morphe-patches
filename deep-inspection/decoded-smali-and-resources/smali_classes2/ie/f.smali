.class public abstract Lie/f;
.super Landroidx/recyclerview/widget/RecyclerView;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Lie/k0;
.implements Lqe/b;
.implements Lie/v0;


# static fields
.field public static final synthetic u:I


# instance fields
.field public e:Lne/a;

.field public final h:Lmm/j;

.field public i:F

.field public j:F

.field public final k:I

.field public l:Lqe/p;

.field public final m:Landroid/view/VelocityTracker;

.field public n:Z

.field public o:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public final p:Lie/x0;

.field public q:Landroid/animation/AnimatorSet;

.field public final r:Ljava/lang/String;

.field public final s:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final t:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p2, 0x1d

    invoke-static {p1, p2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lie/f;->h:Lmm/j;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    const-string v0, "get(context)"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    mul-int/2addr p2, v0

    iput p2, p0, Lie/f;->k:I

    new-instance p2, Lqe/p;

    new-instance v0, Lie/e;

    invoke-direct {v0, p0}, Lie/e;-><init>(Lie/f;)V

    invoke-direct {p2, p0, v0}, Lqe/p;-><init>(Lie/f;Lie/e;)V

    iput-object p2, p0, Lie/f;->l:Lqe/p;

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p2

    const-string v0, "obtain()"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lie/f;->m:Landroid/view/VelocityTracker;

    new-instance p2, Landroid/animation/AnimatorSet;

    invoke-direct {p2}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object p2, p0, Lie/f;->q:Landroid/animation/AnimatorSet;

    const-string p2, "BaseRecentsView"

    iput-object p2, p0, Lie/f;->r:Ljava/lang/String;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lie/f;->s:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, p2

    :goto_0
    iput-boolean v1, p0, Lie/f;->t:Z

    invoke-virtual {p0, p2}, Landroid/view/View;->setWillNotDraw(Z)V

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setOverScrollMode(I)V

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutDirection(I)V

    invoke-virtual {p0, p1}, Lie/f;->t(Landroid/content/Context;)V

    new-instance v0, Lie/x0;

    invoke-direct {v0, p1, p0}, Lie/x0;-><init>(Landroid/content/Context;Lie/f;)V

    iput-object v0, p0, Lie/f;->p:Lie/x0;

    invoke-virtual {p0, p2}, Landroid/view/View;->setFocusable(Z)V

    return-void
.end method

.method private final getCurrentVelocity()F
    .locals 4

    iget-object p0, p0, Lie/f;->m:Landroid/view/VelocityTracker;

    invoke-virtual {p0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    float-to-double v0, v0

    invoke-virtual {p0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result p0

    float-to-double v2, p0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method private final getRunningTaskIndex()I
    .locals 1

    invoke-virtual {p0}, Lie/f;->getRunningTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static h(Landroid/view/View;)Landroid/animation/ObjectAnimator;
    .locals 4

    sget-object v0, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    const/4 v1, 0x1

    new-array v1, v1, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput v3, v1, v2

    invoke-static {p0, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-string v0, "ofFloat(view, View.TRANSLATION_X, 0f)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static j(Lie/f;II)V
    .locals 2

    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_1

    move p1, v1

    :cond_1
    invoke-virtual {p0}, Lie/f;->getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->q(IZ)V

    return-void
.end method


# virtual methods
.method public abstract A(II)V
.end method

.method public abstract a(Landroid/view/View;)V
.end method

.method public abstract b(F)V
.end method

.method public final computeScroll()V
    .locals 3

    invoke-super {p0}, Landroid/view/View;->computeScroll()V

    invoke-virtual {p0}, Lie/f;->getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->R:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lie/f;->e:Lne/a;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lne/a;->a()V

    :cond_1
    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    new-instance v1, Ln8/b;

    const/4 v2, 0x7

    invoke-direct {v1, v2, p0}, Ln8/b;-><init>(ILjava/lang/Object;)V

    new-instance p0, Lcn/i;

    invoke-direct {p0, v0, v1}, Lcn/i;-><init>(Ly0/b1;Ln8/b;)V

    invoke-virtual {p0}, Lcn/i;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lse/r;

    invoke-virtual {v0}, Lse/r;->t()F

    move-result v1

    invoke-virtual {v0, v1}, Lse/r;->q(F)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "event"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lie/f;->m:Landroid/view/VelocityTracker;

    invoke-virtual {v2, v1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_2

    iget-object v2, v0, Lie/f;->e:Lne/a;

    if-eqz v2, :cond_0

    iget-object v3, v2, Lne/a;->i:Lc6/a;

    invoke-virtual {v3}, Lc6/a;->c()Z

    move-result v6

    if-nez v6, :cond_0

    iget-object v6, v3, Lc6/a;->c:Ljava/lang/Object;

    move-object v7, v6

    check-cast v7, Lne/f;

    iget v7, v7, Lne/f;->c:I

    check-cast v6, Lne/f;

    iget v6, v6, Lne/f;->b:I

    sub-int/2addr v7, v6

    iget-object v3, v3, Lc6/a;->d:Ljava/lang/Object;

    move-object v6, v3

    check-cast v6, Lne/f;

    iget v6, v6, Lne/f;->c:I

    check-cast v3, Lne/f;

    iget v3, v3, Lne/f;->b:I

    sub-int/2addr v6, v3

    mul-int/2addr v7, v7

    mul-int/2addr v6, v6

    add-int/2addr v6, v7

    iget-object v2, v2, Lne/a;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    const-string v3, "get(view.context)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v3

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    mul-int/2addr v2, v3

    if-le v6, v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v5

    :goto_0
    iput-boolean v2, v0, Lie/f;->n:Z

    iget-object v2, v0, Lie/f;->e:Lne/a;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lne/a;->e()V

    :cond_1
    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/RecyclerView;->stopScroll()V

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_7

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iput v2, v0, Lie/f;->i:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, v0, Lie/f;->j:F

    goto :goto_3

    :cond_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-ne v3, v4, :cond_7

    const/16 v3, 0x3e8

    invoke-virtual {v2, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v3

    const/4 v6, 0x0

    cmpg-float v3, v3, v6

    if-nez v3, :cond_3

    move v3, v4

    goto :goto_1

    :cond_3
    move v3, v5

    :goto_1
    if-nez v3, :cond_5

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v2

    cmpg-float v2, v2, v6

    if-nez v2, :cond_4

    move v2, v4

    goto :goto_2

    :cond_4
    move v2, v5

    :goto_2
    if-nez v2, :cond_5

    iget-boolean v2, v0, Lie/f;->n:Z

    if-eqz v2, :cond_6

    :cond_5
    const-string v2, "fling in dispatchTouchEvent"

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, v5, v5}, Lie/f;->fling(II)Z

    :cond_6
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_7

    iget v2, v0, Lie/f;->i:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sub-float/2addr v2, v3

    iget v3, v0, Lie/f;->j:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    sub-float/2addr v3, v6

    mul-float/2addr v2, v2

    mul-float/2addr v3, v3

    add-float/2addr v3, v2

    iget v2, v0, Lie/f;->k:I

    int-to-float v2, v2

    cmpg-float v2, v3, v2

    if-gtz v2, :cond_7

    invoke-virtual/range {p0 .. p0}, Lie/f;->e()V

    :cond_7
    :goto_3
    iget-object v2, v0, Lie/f;->l:Lqe/p;

    if-eqz v2, :cond_3e

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    iget-object v6, v2, Lqe/p;->m:Landroid/graphics/Point;

    iget-object v7, v2, Lqe/p;->l:Landroid/graphics/Point;

    iget-object v8, v2, Lqe/p;->k:Landroid/graphics/Point;

    iget-object v9, v2, Lqe/p;->j:Landroid/graphics/Point;

    const/4 v10, 0x2

    const/4 v11, -0x1

    if-eqz v3, :cond_f

    if-eq v3, v10, :cond_c

    const/4 v7, 0x6

    if-eq v3, v7, :cond_8

    goto/16 :goto_6

    :cond_8
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v7

    iget v12, v2, Lqe/p;->s:I

    if-ne v7, v12, :cond_10

    if-nez v3, :cond_9

    move v3, v4

    goto :goto_4

    :cond_9
    move v3, v5

    :goto_4
    if-ne v3, v4, :cond_a

    move v3, v4

    goto :goto_5

    :cond_a
    if-nez v3, :cond_b

    move v3, v5

    :goto_5
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getRawX(I)F

    move-result v7

    float-to-int v7, v7

    iget v12, v8, Landroid/graphics/Point;->x:I

    iget v13, v9, Landroid/graphics/Point;->x:I

    sub-int/2addr v12, v13

    sub-int/2addr v7, v12

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getRawY(I)F

    move-result v12

    float-to-int v12, v12

    iget v13, v8, Landroid/graphics/Point;->y:I

    iget v14, v9, Landroid/graphics/Point;->y:I

    sub-int/2addr v13, v14

    sub-int/2addr v12, v13

    invoke-virtual {v9, v7, v12}, Landroid/graphics/Point;->set(II)V

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getRawX(I)F

    move-result v7

    float-to-int v7, v7

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getRawY(I)F

    move-result v9

    float-to-int v9, v9

    invoke-virtual {v8, v7, v9}, Landroid/graphics/Point;->set(II)V

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    iput v3, v2, Lqe/p;->s:I

    goto :goto_6

    :cond_b
    new-instance v0, Landroidx/fragment/app/y;

    invoke-direct {v0}, Landroidx/fragment/app/y;-><init>()V

    throw v0

    :cond_c
    iget v3, v2, Lqe/p;->s:I

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v3

    if-ne v3, v11, :cond_d

    goto :goto_6

    :cond_d
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getRawX(I)F

    move-result v12

    float-to-int v12, v12

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getRawY(I)F

    move-result v3

    float-to-int v3, v3

    if-ltz v12, :cond_10

    if-gez v3, :cond_e

    goto :goto_6

    :cond_e
    iget v13, v8, Landroid/graphics/Point;->x:I

    sub-int v13, v12, v13

    iget v14, v8, Landroid/graphics/Point;->y:I

    sub-int v14, v3, v14

    invoke-virtual {v7, v13, v14}, Landroid/graphics/Point;->set(II)V

    iget v7, v9, Landroid/graphics/Point;->x:I

    sub-int v7, v12, v7

    iget v9, v9, Landroid/graphics/Point;->y:I

    sub-int v9, v3, v9

    invoke-virtual {v6, v7, v9}, Landroid/graphics/Point;->set(II)V

    invoke-virtual {v8, v12, v3}, Landroid/graphics/Point;->set(II)V

    goto :goto_6

    :cond_f
    invoke-virtual {v1, v5}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    iput v3, v2, Lqe/p;->s:I

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v12

    float-to-int v12, v12

    invoke-virtual {v9, v3, v12}, Landroid/graphics/Point;->set(II)V

    iget v3, v9, Landroid/graphics/Point;->x:I

    iget v9, v9, Landroid/graphics/Point;->y:I

    invoke-virtual {v8, v3, v9}, Landroid/graphics/Point;->set(II)V

    invoke-virtual {v7, v5, v5}, Landroid/graphics/Point;->set(II)V

    invoke-virtual {v6, v5, v5}, Landroid/graphics/Point;->set(II)V

    :cond_10
    :goto_6
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v7, 0x0

    iget-object v8, v2, Lqe/p;->h:Lum/a;

    iget-object v9, v2, Lqe/p;->e:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v12, v2, Lqe/p;->q:Lqe/k;

    if-eqz v3, :cond_38

    if-eq v3, v4, :cond_35

    if-eq v3, v10, :cond_12

    const/4 v5, 0x3

    if-eq v3, v5, :cond_35

    :cond_11
    move v3, v4

    goto/16 :goto_1a

    :cond_12
    iget v3, v2, Lqe/p;->r:I

    invoke-static {v3}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v3

    if-eq v3, v4, :cond_13

    move v3, v5

    goto :goto_7

    :cond_13
    iget-object v3, v2, Lqe/p;->o:Landroid/view/View;

    if-eqz v3, :cond_14

    invoke-virtual {v12, v3, v1}, Lqe/k;->d(Landroid/view/View;Landroid/view/MotionEvent;)V

    :cond_14
    move v3, v4

    :goto_7
    if-nez v3, :cond_11

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v13

    iget v14, v6, Landroid/graphics/Point;->x:I

    iget v6, v6, Landroid/graphics/Point;->y:I

    invoke-virtual {v9}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v15

    if-eqz v15, :cond_16

    invoke-virtual {v15}, Landroidx/recyclerview/widget/x1;->h()Z

    move-result v16

    if-eqz v16, :cond_15

    move/from16 v16, v14

    goto :goto_8

    :cond_15
    move/from16 v16, v6

    :goto_8
    invoke-virtual {v15}, Landroidx/recyclerview/widget/x1;->h()Z

    move-result v15

    if-eqz v15, :cond_17

    move v14, v6

    goto :goto_9

    :cond_16
    move v14, v5

    move/from16 v16, v14

    :cond_17
    :goto_9
    invoke-interface {v8}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-nez v6, :cond_34

    iget-boolean v6, v2, Lqe/p;->n:Z

    if-nez v6, :cond_34

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v6

    iget v8, v2, Lqe/p;->p:I

    if-le v6, v8, :cond_34

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v6

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->abs(I)I

    move-result v8

    if-le v6, v8, :cond_33

    iget v6, v12, Lqe/k;->D:I

    if-ne v6, v10, :cond_18

    move v6, v4

    goto :goto_a

    :cond_18
    move v6, v5

    :goto_a
    if-eqz v6, :cond_19

    invoke-virtual {v9, v3, v13}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object v3

    iput-object v3, v2, Lqe/p;->o:Landroid/view/View;

    :cond_19
    iget-object v3, v2, Lqe/p;->o:Landroid/view/View;

    if-eqz v3, :cond_33

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "Swipe started: "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v9}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v13

    const/4 v14, 0x0

    const/4 v15, 0x0

    new-instance v6, Lqe/n;

    invoke-direct {v6, v2, v7}, Lqe/n;-><init>(Lqe/p;Lkotlin/coroutines/Continuation;)V

    const/16 v17, 0x3

    const/16 v18, 0x0

    move-object/from16 v16, v6

    invoke-static/range {v13 .. v18}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iput v10, v2, Lqe/p;->r:I

    iget-object v6, v12, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    if-nez v8, :cond_1a

    goto/16 :goto_18

    :cond_1a
    iput-object v3, v12, Lqe/k;->x:Landroid/view/View;

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v8

    const-string v9, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.touchcontroller.ItemTouchHelperListener"

    invoke-static {v8, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lqe/a;

    check-cast v8, Lie/u0;

    iget v8, v8, Lie/u0;->e:I

    iput v8, v12, Lqe/k;->D:I

    move-object v8, v6

    check-cast v8, Lqe/b;

    invoke-interface {v8, v3}, Lqe/b;->a(Landroid/view/View;)V

    invoke-virtual {v6, v3}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v9

    iput v9, v12, Lqe/k;->s:I

    if-ne v9, v11, :cond_1b

    const-string v5, "return: targetIdx is invalid"

    invoke-static {v12, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_13

    :cond_1b
    iget v9, v12, Lqe/k;->t:I

    if-ne v9, v11, :cond_1c

    move-object v9, v8

    check-cast v9, Lie/f;

    invoke-virtual {v9}, Lie/f;->getCurrentAdapterPosition()I

    move-result v9

    iput v9, v12, Lqe/k;->t:I

    :cond_1c
    iget v9, v12, Lqe/k;->u:I

    if-ne v9, v11, :cond_1f

    iget v9, v12, Lqe/k;->s:I

    iget v13, v12, Lqe/k;->t:I

    if-ne v9, v13, :cond_1d

    move v9, v4

    goto :goto_b

    :cond_1d
    if-ge v9, v13, :cond_1e

    move v9, v10

    goto :goto_b

    :cond_1e
    move v9, v5

    :goto_b
    iput v9, v12, Lqe/k;->u:I

    :cond_1f
    iget v9, v12, Lqe/k;->v:I

    if-ne v9, v11, :cond_26

    iget v9, v12, Lqe/k;->u:I

    iget v13, v12, Lqe/k;->s:I

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v14

    invoke-static {v14}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v14}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result v14

    if-ne v14, v4, :cond_20

    goto :goto_d

    :cond_20
    invoke-virtual {v12}, Lqe/k;->c()Loe/a;

    move-result-object v14

    invoke-interface {v14}, Loe/a;->f()Z

    move-result v14

    if-nez v14, :cond_25

    if-ne v9, v4, :cond_21

    goto :goto_e

    :cond_21
    iget v9, v12, Lqe/k;->s:I

    if-eqz v9, :cond_24

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v9

    if-eqz v9, :cond_22

    invoke-virtual {v9}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    goto :goto_c

    :cond_22
    move-object v9, v7

    :goto_c
    invoke-static {v9}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    sub-int/2addr v9, v4

    if-ne v13, v9, :cond_23

    goto :goto_d

    :cond_23
    move v9, v4

    goto :goto_f

    :cond_24
    :goto_d
    move v9, v5

    goto :goto_f

    :cond_25
    :goto_e
    move v9, v10

    :goto_f
    iput v9, v12, Lqe/k;->v:I

    :cond_26
    iget v9, v12, Lqe/k;->w:I

    if-ne v9, v11, :cond_2b

    iget v9, v12, Lqe/k;->u:I

    iget v13, v12, Lqe/k;->s:I

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v14

    if-eqz v14, :cond_27

    invoke-virtual {v14}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    :cond_27
    invoke-static {v7}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    sub-int/2addr v7, v4

    if-ne v13, v7, :cond_28

    if-ne v9, v4, :cond_28

    goto :goto_11

    :cond_28
    if-gt v4, v13, :cond_29

    if-ge v13, v7, :cond_29

    move v7, v4

    goto :goto_10

    :cond_29
    move v7, v5

    :goto_10
    if-eqz v7, :cond_2a

    if-ne v9, v10, :cond_2a

    :goto_11
    move v5, v4

    :cond_2a
    iput v5, v12, Lqe/k;->w:I

    :cond_2b
    iget v5, v12, Lqe/k;->r:I

    if-ne v5, v11, :cond_2c

    iget-object v5, v12, Lqe/k;->L:Lmm/j;

    invoke-virtual {v5}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getPageSpacing()I

    move-result v5

    iput v5, v12, Lqe/k;->r:I

    :cond_2c
    iget v5, v12, Lqe/k;->D:I

    const-string v7, "rv.context"

    if-ne v5, v10, :cond_2d

    new-instance v5, Lre/d;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v5, v9}, Lre/d;-><init>(Landroid/content/Context;)V

    goto :goto_12

    :cond_2d
    new-instance v5, Lre/a;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v5, v9}, Lre/a;-><init>(Landroid/content/Context;)V

    :goto_12
    iput-object v5, v12, Lqe/k;->F:Lre/a;

    iget v5, v12, Lqe/k;->s:I

    iget v7, v12, Lqe/k;->t:I

    iget v9, v12, Lqe/k;->u:I

    iget v10, v12, Lqe/k;->v:I

    iget v11, v12, Lqe/k;->w:I

    iget v13, v12, Lqe/k;->D:I

    const-string v14, "targetIdx = "

    const-string v15, ", centerIdx = "

    const-string v4, ", posOnScreen = "

    invoke-static {v14, v5, v15, v7, v4}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", animType = "

    const-string v7, ", scrollDir = "

    invoke-static {v4, v9, v5, v10, v7}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v5, ", layoutType = "

    const-string v7, ", isRTL = "

    invoke-static {v4, v11, v5, v13, v7}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    iget-boolean v5, v12, Lqe/k;->I:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v12, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_13
    iget-object v4, v12, Lqe/k;->m:Landroid/view/VelocityTracker;

    invoke-virtual {v4}, Landroid/view/VelocityTracker;->clear()V

    invoke-virtual {v12}, Lqe/k;->a()Z

    move-result v4

    invoke-static {v3, v4}, Luh/a;->I(Landroid/view/View;Z)F

    move-result v4

    iput v4, v12, Lqe/k;->j:F

    invoke-virtual {v12}, Lqe/k;->a()Z

    move-result v4

    if-eqz v4, :cond_2e

    iget-object v4, v12, Lqe/k;->h:Lqe/m;

    check-cast v4, Lqe/p;

    iget-object v4, v4, Lqe/p;->m:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    if-lez v4, :cond_2e

    const/4 v4, 0x1

    goto :goto_14

    :cond_2e
    const/4 v4, 0x0

    :goto_14
    iput-boolean v4, v12, Lqe/k;->k:Z

    invoke-virtual {v6, v3}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v4

    check-cast v8, Lie/f;

    invoke-virtual {v8}, Lie/f;->getCurrentAdapterPosition()I

    move-result v5

    if-ne v4, v5, :cond_2f

    const/4 v4, 0x1

    :goto_15
    const/4 v5, 0x1

    goto :goto_16

    :cond_2f
    if-ge v4, v5, :cond_30

    const/4 v4, 0x2

    goto :goto_15

    :cond_30
    const/4 v4, 0x0

    goto :goto_15

    :goto_16
    if-eq v4, v5, :cond_32

    iget v4, v12, Lqe/k;->D:I

    if-eqz v4, :cond_31

    const/4 v5, 0x2

    if-ne v4, v5, :cond_32

    :cond_31
    const/4 v4, 0x1

    goto :goto_17

    :cond_32
    const/4 v4, 0x0

    :goto_17
    iput-boolean v4, v12, Lqe/k;->C:Z

    const/4 v5, 0x0

    iput-boolean v5, v12, Lqe/k;->l:Z

    iget-boolean v5, v12, Lqe/k;->k:Z

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "init() => isSwipeDown: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", isSwipeDownBlocked: "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", targetView: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v3, 0x1

    goto :goto_19

    :cond_33
    :goto_18
    move v3, v4

    :goto_19
    iput-boolean v3, v2, Lqe/p;->n:Z

    goto :goto_1a

    :cond_34
    move v3, v4

    iput v3, v2, Lqe/p;->r:I

    goto :goto_1a

    :cond_35
    move v3, v4

    iget v4, v2, Lqe/p;->r:I

    invoke-static {v4}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v4

    if-eq v4, v3, :cond_36

    goto :goto_1a

    :cond_36
    iget-object v4, v2, Lqe/p;->o:Landroid/view/View;

    if-eqz v4, :cond_37

    invoke-virtual {v12, v4, v1}, Lqe/k;->d(Landroid/view/View;Landroid/view/MotionEvent;)V

    :cond_37
    :goto_1a
    const/4 v4, 0x0

    move v5, v4

    goto :goto_1b

    :cond_38
    move v3, v4

    invoke-virtual {v9}, Landroidx/recyclerview/widget/RecyclerView;->stopScroll()V

    iput v3, v2, Lqe/p;->r:I

    const/4 v3, 0x0

    iput-boolean v3, v2, Lqe/p;->n:Z

    invoke-interface {v8}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_39

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-virtual {v9, v4, v5}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object v4

    iput-object v4, v2, Lqe/p;->o:Landroid/view/View;

    :cond_39
    iput-boolean v3, v12, Lqe/k;->G:Z

    iget-object v4, v12, Lqe/k;->n:Landroidx/dynamicanimation/animation/q;

    if-eqz v4, :cond_3a

    iget-boolean v5, v4, Landroidx/dynamicanimation/animation/k;->f:Z

    if-eqz v5, :cond_3a

    invoke-virtual {v4}, Landroidx/dynamicanimation/animation/k;->c()V

    iput-object v7, v12, Lqe/k;->n:Landroidx/dynamicanimation/animation/q;

    :cond_3a
    iget-object v4, v12, Lqe/k;->p:Landroid/animation/ValueAnimator;

    if-eqz v4, :cond_3b

    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v5

    if-eqz v5, :cond_3b

    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->cancel()V

    iput-object v7, v12, Lqe/k;->p:Landroid/animation/ValueAnimator;

    :cond_3b
    iget-object v4, v12, Lqe/k;->q:Landroid/animation/ValueAnimator;

    if-eqz v4, :cond_3c

    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v5

    if-eqz v5, :cond_3c

    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->cancel()V

    iput-object v7, v12, Lqe/k;->q:Landroid/animation/ValueAnimator;

    :cond_3c
    move v5, v3

    :goto_1b
    iget v2, v2, Lqe/p;->r:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3d

    const/4 v2, 0x1

    goto :goto_1c

    :cond_3d
    move v2, v5

    :goto_1c
    const/4 v3, 0x1

    if-ne v2, v3, :cond_3f

    move v5, v3

    goto :goto_1d

    :cond_3e
    move v3, v4

    :cond_3f
    :goto_1d
    if-eqz v5, :cond_40

    return v3

    :cond_40
    invoke-super/range {p0 .. p1}, Landroidx/recyclerview/widget/RecyclerView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public final e()V
    .locals 5

    invoke-virtual {p0}, Lie/f;->getRunningTaskId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "backKeyPressed, runningTaskId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lie/f;->l:Lqe/p;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, v0, Lqe/p;->q:Lqe/k;

    iput-boolean v1, v0, Lqe/k;->G:Z

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskAdapter"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lie/u0;

    invoke-virtual {p0}, Lie/f;->getRunningTaskId()I

    move-result v3

    invoke-virtual {v0, v3}, Lie/u0;->e(I)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lie/f;->getRunningTaskId()I

    move-result v0

    const/4 v4, -0x1

    if-eq v0, v4, :cond_5

    invoke-virtual {p0}, Lie/f;->getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->f()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lie/f;->getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "failed launchRunningTask by gesture active"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lie/f;->getRunningTaskId()I

    move-result v0

    if-ne v0, v4, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v1

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lie/u0;

    invoke-virtual {v1, v0}, Lie/u0;->a(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lie/f;->q(I)V

    :goto_1
    return-void

    :cond_5
    :goto_2
    invoke-virtual {p0}, Lie/f;->getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v3, v0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->r(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;II)V

    return-void
.end method

.method public f(II)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final fling(II)Z
    .locals 2

    if-eqz p1, :cond_0

    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    sget-object v1, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->RECENTS_SCROLLING:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {v0, p0, v1}, Lcom/honeyspace/common/performance/JankWrapper;->begin(Landroid/view/View;Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskAdapter"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lie/u0;

    invoke-direct {p0}, Lie/f;->getCurrentVelocity()F

    move-result v1

    iget-object v0, v0, Lie/u0;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iput v1, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->v:F

    iget-object v0, p0, Lie/f;->e:Lne/a;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2}, Lne/a;->b(II)Z

    move-result p0

    return p0

    :cond_1
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->fling(II)Z

    move-result p0

    return p0
.end method

.method public final g()V
    .locals 2

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskView"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;->a()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getCurrentAdapterPosition()I
    .locals 7

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-static {v1}, Ly0/j;->c(Landroid/view/ViewGroup$MarginLayoutParams;)I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_1

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-static {v0}, Ly0/j;->b(Landroid/view/ViewGroup$MarginLayoutParams;)I

    move-result v0

    goto :goto_1

    :cond_1
    move v0, v3

    :goto_1
    sub-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v2

    invoke-virtual {v2}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const v3, 0x7fffffff

    :cond_2
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v5

    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v6

    add-int/2addr v6, v5

    div-int/lit8 v6, v6, 0x2

    sub-int v5, v1, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-le v3, v5, :cond_2

    move-object v0, v4

    move v3, v5

    goto :goto_2

    :cond_3
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p0

    return p0
.end method

.method public getEnterAnimPrepareTaskCount()I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method

.method public final getEnteringAnimatorSet()Landroid/animation/AnimatorSet;
    .locals 0

    iget-object p0, p0, Lie/f;->q:Landroid/animation/AnimatorSet;

    return-object p0
.end method

.method public getFirstBindingCompleteTaskCount()I
    .locals 0

    const/4 p0, 0x3

    return p0
.end method

.method public final getNextTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;
    .locals 1

    invoke-direct {p0}, Lie/f;->getRunningTaskIndex()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lie/f;->l(I)Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object p0

    return-object p0
.end method

.method public final getRecentsViewPaddingBottom()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lie/f;->s:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public getRunningTaskId()I
    .locals 0

    invoke-virtual {p0}, Lie/f;->getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object p0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->Z:I

    return p0
.end method

.method public final getRunningTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;
    .locals 1

    invoke-virtual {p0}, Lie/f;->getRunningTaskId()I

    move-result v0

    invoke-virtual {p0, v0}, Lie/f;->m(I)Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object p0

    return-object p0
.end method

.method public final getSnapScrollHelper()Lne/a;
    .locals 0

    iget-object p0, p0, Lie/f;->e:Lne/a;

    return-object p0
.end method

.method public final getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 0

    iget-object p0, p0, Lie/f;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lie/f;->r:Ljava/lang/String;

    return-object p0
.end method

.method public final getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;
    .locals 0

    iget-object p0, p0, Lie/f;->o:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "taskListViewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTouchController()Lqe/p;
    .locals 0

    iget-object p0, p0, Lie/f;->l:Lqe/p;

    return-object p0
.end method

.method public final i(Landroid/view/View;IZ)V
    .locals 2

    const-string v0, "targetView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dismissRemovedTask "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lk9/a;->r(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    new-instance v1, Lie/c;

    invoke-direct {v1, p0, p2, p1, p3}, Lie/c;-><init>(Lie/f;ILandroid/view/View;Z)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public abstract k(ZLum/a;)Landroid/animation/AnimatorSet;
.end method

.method public final l(I)Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;
    .locals 0

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    instance-of p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final m(I)Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;
    .locals 5

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskView"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object v1

    instance-of v2, v1, Ljava/util/Collection;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v2, v2, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v2, v2, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    const/4 v4, 0x1

    if-ne v2, p1, :cond_3

    move v2, v4

    goto :goto_0

    :cond_3
    move v2, v3

    :goto_0
    if-eqz v2, :cond_2

    move v3, v4

    :cond_4
    :goto_1
    if-eqz v3, :cond_0

    return-object v0

    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method public n(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)Z
    .locals 0

    const-string p0, "taskView"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public o()V
    .locals 6

    invoke-virtual {p0}, Lie/f;->getCurrentAdapterPosition()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_3

    const-string v1, "launchCurrentTask invalid position"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lie/f;->getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v1

    iget-boolean v2, v1, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->h0:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    iget-object v2, v1, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->j0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->m:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->F0:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-interface {v1, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v4, :cond_1

    move v1, v4

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v3

    :goto_1
    if-eqz v1, :cond_2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_2

    move v0, v3

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-le v1, v4, :cond_3

    move v0, v4

    :cond_3
    :goto_2
    invoke-virtual {p0, v0}, Lie/f;->q(I)V

    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 3

    invoke-super {p0}, Landroidx/recyclerview/widget/RecyclerView;->onDetachedFromWindow()V

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    invoke-virtual {v0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.viewholder.TaskViewHolder"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lse/r;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    const/16 v2, 0x9

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    move v2, v3

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    neg-float v0, v0

    const/16 v2, 0xa

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    move v6, v2

    move v2, v0

    move v0, v6

    :goto_0
    cmpg-float v4, v0, v3

    const/4 v5, 0x0

    if-nez v4, :cond_1

    move v4, v1

    goto :goto_1

    :cond_1
    move v4, v5

    :goto_1
    if-eqz v4, :cond_3

    cmpg-float v4, v2, v3

    if-nez v4, :cond_2

    move v4, v1

    goto :goto_2

    :cond_2
    move v4, v5

    :goto_2
    if-nez v4, :cond_7

    :cond_3
    cmpl-float p1, v0, v3

    if-gtz p1, :cond_4

    cmpl-float p1, v2, v3

    if-lez p1, :cond_5

    :cond_4
    move v5, v1

    :cond_5
    if-eqz v5, :cond_6

    invoke-virtual {p0}, Lie/f;->y()V

    goto :goto_3

    :cond_6
    invoke-virtual {p0}, Lie/f;->x()V

    :goto_3
    return v1

    :cond_7
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public p(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V
    .locals 3

    iget-object v0, p0, Lie/f;->q:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "launchTask() enteringAnimator cancel"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lie/f;->q:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/shared/recents/model/Task;

    iget-object p0, p0, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {p0}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "taskView.tasks[0].key.packageName"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    aput-object p0, v1, p1

    const/4 p0, 0x2

    const-string p1, "Tap"

    aput-object p1, v1, p0

    new-instance p0, Ltf/d;

    invoke-direct {p0, v0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p1, Ltf/a;

    invoke-direct {p1}, Ltf/a;-><init>()V

    const-string v0, "Open recent app"

    iput-object v0, p1, Ltf/a;->a:Ljava/lang/String;

    iput-object v1, p1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {p0, p1}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    return-void
.end method

.method public final q(I)V
    .locals 3

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const-string p1, "launchTaskByPosition failed"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "launchTaskByPosition: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskAdapter"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lie/u0;

    iget-object v1, v1, Lie/u0;->o:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lee/b;

    iget-object v0, v0, Lee/b;->a:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v0, v0, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v0, v0, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    :cond_2
    :goto_0
    invoke-virtual {p0, v0}, Lie/f;->m(I)Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lie/f;->getCurrentAdapterPosition()I

    move-result v1

    invoke-virtual {p0, v1, p1}, Lie/f;->f(II)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0, v0}, Lie/f;->p(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    return-void

    :cond_4
    :goto_1
    iget-object v0, p0, Lie/f;->e:Lne/a;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lne/a;->e()V

    :cond_5
    new-instance v0, Lie/b;

    invoke-direct {v0, p1}, Lie/b;-><init>(I)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/c2;)V

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    return-void
.end method

.method public r(Landroid/view/View;F)V
    .locals 0

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method

.method public abstract s(I)Z
.end method

.method public final setEnteringAnimatorSet(Landroid/animation/AnimatorSet;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lie/f;->q:Landroid/animation/AnimatorSet;

    return-void
.end method

.method public final setSnapScrollHelper(Lne/a;)V
    .locals 0

    iput-object p1, p0, Lie/f;->e:Lne/a;

    return-void
.end method

.method public final setTaskListViewModel(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lie/f;->o:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    return-void
.end method

.method public final setTouchController(Lqe/p;)V
    .locals 0

    iput-object p1, p0, Lie/f;->l:Lqe/p;

    return-void
.end method

.method public abstract t(Landroid/content/Context;)V
.end method

.method public u()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lie/f;->l:Lqe/p;

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    return-void
.end method

.method public v()V
    .locals 0

    return-void
.end method

.method public final w(ILum/a;)V
    .locals 1

    const-string v0, "showTaskMenu"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    invoke-virtual {p0, p1}, Lie/f;->s(I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lie/d;

    invoke-direct {v0, p0, p2}, Lie/d;-><init>(Lie/f;Lum/a;)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/c2;)V

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    return-void

    :cond_1
    :goto_0
    invoke-interface {p2}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public abstract x()V
.end method

.method public abstract y()V
.end method

.method public final z(I)Z
    .locals 1

    const/4 v0, 0x0

    invoke-super {p0, p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->fling(II)Z

    move-result p0

    return p0
.end method
