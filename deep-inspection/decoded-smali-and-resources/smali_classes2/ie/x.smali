.class public final Lie/x;
.super Lie/f;
.source "SourceFile"


# static fields
.field public static final synthetic z:I


# instance fields
.field public v:Landroid/view/View;

.field public final w:Landroid/graphics/RectF;

.field public final x:Landroid/graphics/RectF;

.field public y:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lie/f;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lie/x;->w:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lie/x;->x:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lie/f;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    new-instance v1, Lie/v;

    invoke-direct {v1, p0}, Lie/v;-><init>(Lie/x;)V

    invoke-virtual {p1, p2, v0, v1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->collectRecentStyleChange(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Lum/c;)V

    return-void
.end method


# virtual methods
.method public final A(II)V
    .locals 0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->invalidateItemDecorations()V

    return-void
.end method

.method public final B(IIZ)Z
    .locals 4

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-nez v0, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getFocusedChild()Landroid/view/View;

    move-result-object v2

    const-string v3, "focusedChild"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v3, v2, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    if-eqz v3, :cond_2

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v2

    iput v2, p0, Lie/x;->y:I

    :cond_2
    iget v2, p0, Lie/x;->y:I

    add-int/2addr v2, p1

    const/4 p1, 0x1

    if-nez p3, :cond_6

    if-ltz v2, :cond_3

    if-lt v2, v0, :cond_6

    :cond_3
    const/16 p0, 0x15

    if-eq p2, p0, :cond_4

    const/16 p0, 0x16

    if-eq p2, p0, :cond_4

    const/16 p0, 0x3d

    if-ne p2, p0, :cond_5

    :cond_4
    move v1, p1

    :cond_5
    return v1

    :cond_6
    const/16 v3, 0x13

    if-eq p2, v3, :cond_8

    const/16 v3, 0x14

    if-eq p2, v3, :cond_7

    goto :goto_1

    :cond_7
    rem-int/lit8 p2, v2, 0x2

    if-nez p2, :cond_9

    return v1

    :cond_8
    rem-int/lit8 p2, v2, 0x2

    if-ne p2, p1, :cond_9

    return v1

    :cond_9
    :goto_1
    add-int/2addr v2, v0

    rem-int/2addr v2, v0

    if-nez v2, :cond_c

    if-eqz p3, :cond_c

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p2

    instance-of p3, p2, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz p3, :cond_a

    check-cast p2, Landroidx/recyclerview/widget/GridLayoutManager;

    goto :goto_2

    :cond_a
    const/4 p2, 0x0

    :goto_2
    if-eqz p2, :cond_b

    const/4 p3, -0x1

    invoke-virtual {p2, v1, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->k1(II)V

    :cond_b
    new-instance p2, Lq0/n;

    const/4 p3, 0x6

    invoke-direct {p2, v2, p3, p0}, Lq0/n;-><init>(IILjava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_3

    :cond_c
    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/RecyclerView;->seslSnapScrollToPosition(I)V

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForLayoutPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object p2

    if-eqz p2, :cond_d

    iget-object p2, p2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    if-eqz p2, :cond_d

    invoke-virtual {p2}, Landroid/view/View;->requestFocus()Z

    :cond_d
    :goto_3
    iput v2, p0, Lie/x;->y:I

    return p1
.end method

.method public final a(Landroid/view/View;)V
    .locals 1

    const-string v0, "targetView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lie/x;->v:Landroid/view/View;

    return-void
.end method

.method public final b(F)V
    .locals 4

    iget-object v0, p0, Lie/x;->v:Landroid/view/View;

    instance-of v1, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    sget-object v1, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    new-instance v2, Landroid/graphics/PointF;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {p0}, Lie/f;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneFullyScale()Landroid/graphics/PointF;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FLandroid/graphics/PointF;Landroid/graphics/PointF;)Lmm/f;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setLaunchScale(Lmm/f;)V

    iget-object v1, p0, Lie/x;->w:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object p0, p0, Lie/x;->x:Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sub-float/2addr v2, v3

    mul-float/2addr v2, p1

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result p0

    sub-float/2addr v1, p0

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    :cond_1
    return-void
.end method

.method public final c(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    new-instance p1, Lcom/honeyspace/ui/common/widget/a;

    const/16 v0, 0xb

    invoke-direct {p1, v0, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    const/4 p1, 0x1

    invoke-static {p0, p1, p1}, Lie/f;->j(Lie/f;II)V

    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 11

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_e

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

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-eq v0, v1, :cond_b

    const/16 v1, 0x42

    const/4 v4, 0x0

    if-eq v0, v1, :cond_8

    packed-switch v0, :pswitch_data_0

    return v4

    :pswitch_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 v0, 0x15

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    move v3, v4

    :goto_0
    iget-boolean v0, p0, Lie/f;->t:Z

    xor-int/2addr v0, v3

    if-eqz v0, :cond_2

    const/4 v0, 0x2

    goto :goto_1

    :cond_2
    const/4 v0, -0x2

    :goto_1
    invoke-virtual {p0, v0, p1, v4}, Lie/x;->B(IIZ)Z

    move-result p0

    return p0

    :pswitch_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 v0, 0x13

    if-ne p1, v0, :cond_4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getFocusedChild()Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getFocusedChild()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    iput v0, p0, Lie/x;->y:I

    :cond_3
    iget v0, p0, Lie/x;->y:I

    invoke-virtual {p0, v0}, Lie/f;->l(I)Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->hasFocus()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    goto :goto_2

    :cond_4
    iget v0, p0, Lie/x;->y:I

    invoke-virtual {p0, v0}, Lie/f;->l(I)Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->hasFocus()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :goto_2
    move v0, v3

    goto :goto_3

    :cond_5
    move v0, v4

    :goto_3
    if-eqz v0, :cond_6

    goto :goto_4

    :cond_6
    const/16 v0, 0x14

    if-ne p1, v0, :cond_7

    move v2, v3

    :cond_7
    invoke-virtual {p0, v2, p1, v4}, Lie/x;->B(IIZ)Z

    move-result v3

    :goto_4
    return v3

    :cond_8
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getFocusedChild()Landroid/view/View;

    move-result-object p0

    const-string p1, "focusedChild"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    if-eqz p1, :cond_a

    move-object v5, p0

    check-cast v5, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {v5}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->hasFocus()Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-virtual {v5}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    goto :goto_5

    :cond_9
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0xf

    invoke-static/range {v5 .. v10}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;ZZLjava/lang/Runnable;Landroid/animation/AnimatorSet;I)V

    goto :goto_5

    :cond_a
    move v3, v4

    :goto_5
    return v3

    :cond_b
    invoke-virtual {p0}, Landroid/view/View;->isInTouchMode()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Landroid/view/View;->requestFocusFromTouch()Z

    :cond_c
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_6

    :cond_d
    move v2, v3

    :goto_6
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result p1

    invoke-virtual {p0, v2, v1, p1}, Lie/x;->B(IIZ)Z

    move-result p0

    return p0

    :cond_e
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->findChildViewUnder(FF)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lie/x;->v:Landroid/view/View;

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    iget-object v1, p0, Lie/x;->v:Landroid/view/View;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationZ(F)V

    :goto_0
    invoke-virtual {p0, v2}, Lie/x;->b(F)V

    :cond_1
    iput-object v0, p0, Lie/x;->v:Landroid/view/View;

    if-eqz v0, :cond_2

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationZ(F)V

    iget-object v1, p0, Lie/x;->x:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1, v3, v4, v5, v0}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_2
    invoke-virtual {p0}, Lie/f;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    iget-object v1, p0, Lie/x;->w:Landroid/graphics/RectF;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneTopMargin()I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneFullyScale()Landroid/graphics/PointF;

    move-result-object v0

    iget v0, v0, Landroid/graphics/PointF;->y:F

    mul-float/2addr v3, v0

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_3
    invoke-super {p0, p1}, Lie/f;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final k(ZLum/a;)Landroid/animation/AnimatorSet;
    .locals 8

    const-string v0, "endCallback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    const/4 v1, 0x0

    iget-boolean v2, p0, Lie/f;->t:Z

    const-string v3, "instance"

    if-eqz v2, :cond_1

    sget-object v2, Lre/b;->f:Lre/b;

    if-eqz v2, :cond_0

    iget v1, v2, Lre/b;->c:I

    int-to-float v1, v1

    goto :goto_0

    :cond_0
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    sget-object v2, Lre/b;->f:Lre/b;

    if-eqz v2, :cond_3

    iget v1, v2, Lre/b;->c:I

    int-to-float v1, v1

    neg-float v1, v1

    :goto_0
    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationX(F)V

    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v2, 0x2

    new-array v3, v2, [Landroid/animation/Animator;

    const/4 v4, 0x1

    new-array v5, v4, [Landroid/animation/PropertyValuesHolder;

    sget-object v6, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-static {v6, v2}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    const/4 v6, 0x0

    aput-object v2, v5, v6

    invoke-static {p0, v5}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v2

    sget-object v5, Lje/b;->c:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v2, v5}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    aput-object v2, v3, v6

    new-array v2, v4, [Landroid/animation/PropertyValuesHolder;

    sget-object v5, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    new-array v7, v4, [F

    aput v0, v7, v6

    invoke-static {v5, v7}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    aput-object v0, v2, v6

    invoke-static {p0, v2}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    sget-object v2, Lje/b;->b:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v2}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    aput-object v0, v3, v4

    invoke-virtual {v1, v3}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-ne v0, v4, :cond_2

    const-wide/16 v2, 0x128

    goto :goto_1

    :cond_2
    const-wide/16 v2, 0x12c

    :goto_1
    invoke-virtual {v1, v2, v3}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    new-instance v0, Ld7/b;

    invoke-direct {v0, p0, p2, p1, v4}, Ld7/b;-><init>(Lie/f;Lum/a;ZI)V

    invoke-virtual {v1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v1

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final o()V
    .locals 7

    invoke-virtual {p0}, Lie/f;->getNextTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->hasFocus()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getFocusedChild()Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getFocusedChild()Landroid/view/View;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskView"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xf

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;ZZLjava/lang/Runnable;Landroid/animation/AnimatorSet;I)V

    return-void

    :cond_0
    invoke-virtual {p0, v0}, Lie/x;->p(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    :cond_1
    return-void
.end method

.method public final p(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V
    .locals 9

    invoke-super {p0, p1}, Lie/f;->p(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isRunningFreeForm(Ljava/util/List;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lie/f;->getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->k:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v2, "IsNewDex"

    invoke-static {v0, v2}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lie/f;->getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object p0

    invoke-virtual {p0, v2, v2}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->q(IZ)V

    :cond_1
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xf

    move-object v3, p1

    invoke-static/range {v3 .. v8}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;ZZLjava/lang/Runnable;Landroid/animation/AnimatorSet;I)V

    return-void
.end method

.method public final s(I)Z
    .locals 3

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p0

    instance-of v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v0, :cond_0

    check-cast p0, Landroidx/recyclerview/widget/GridLayoutManager;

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

.method public final t(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lie/f;->setSnapScrollHelper(Lne/a;)V

    return-void
.end method

.method public final u()V
    .locals 1

    invoke-super {p0}, Lie/f;->u()V

    const/4 v0, 0x0

    iput-object v0, p0, Lie/x;->v:Landroid/view/View;

    return-void
.end method

.method public final x()V
    .locals 2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v0

    instance-of v0, v0, Landroidx/recyclerview/widget/GridLayoutManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->T0()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-gez v0, :cond_1

    const/4 v0, 0x0

    :cond_1
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->seslSnapScrollToPosition(I)V

    return-void
.end method

.method public final y()V
    .locals 2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v0

    instance-of v0, v0, Landroidx/recyclerview/widget/GridLayoutManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->U0()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-le v1, v0, :cond_1

    move v1, v0

    :cond_1
    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->seslSnapScrollToPosition(I)V

    return-void
.end method
