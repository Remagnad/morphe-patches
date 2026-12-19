.class public final Lqe/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Loe/b;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public A:F

.field public B:Z

.field public C:Z

.field public D:I

.field public final E:Lmm/j;

.field public F:Lre/a;

.field public G:Z

.field public final H:Lne/e;

.field public final I:Z

.field public final J:Lre/g;

.field public K:Z

.field public final L:Lmm/j;

.field public final e:Landroidx/recyclerview/widget/RecyclerView;

.field public final h:Lqe/m;

.field public final i:Ljava/lang/String;

.field public j:F

.field public k:Z

.field public l:Z

.field public final m:Landroid/view/VelocityTracker;

.field public n:Landroidx/dynamicanimation/animation/q;

.field public o:Landroid/animation/ObjectAnimator;

.field public p:Landroid/animation/ValueAnimator;

.field public q:Landroid/animation/ValueAnimator;

.field public r:I

.field public s:I

.field public t:I

.field public u:I

.field public v:I

.field public w:I

.field public x:Landroid/view/View;

.field public final y:Lsf/b;

.field public final z:Lsf/g;


# direct methods
.method public constructor <init>(Lie/f;Lqe/m;)V
    .locals 3

    const-string v0, "touchController"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lqe/k;->h:Lqe/m;

    const-string p2, "SwipeAnimator"

    iput-object p2, p0, Lqe/k;->i:Ljava/lang/String;

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p2

    const-string v0, "obtain()"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lqe/k;->m:Landroid/view/VelocityTracker;

    const/4 p2, -0x1

    iput p2, p0, Lqe/k;->r:I

    iput p2, p0, Lqe/k;->s:I

    iput p2, p0, Lqe/k;->t:I

    iput p2, p0, Lqe/k;->u:I

    iput p2, p0, Lqe/k;->v:I

    iput p2, p0, Lqe/k;->w:I

    new-instance p2, Lqe/j;

    const/4 v0, 0x1

    invoke-direct {p2, p0, v0}, Lqe/j;-><init>(Lqe/k;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lqe/k;->E:Lmm/j;

    new-instance p2, Lre/a;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "rv.context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, v1}, Lre/a;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lqe/k;->F:Lre/a;

    new-instance p2, Lne/e;

    invoke-direct {p2}, Lne/e;-><init>()V

    iput-object p2, p0, Lqe/k;->H:Lne/e;

    new-instance p2, Lqe/j;

    const/4 v1, 0x0

    invoke-direct {p2, p0, v1}, Lqe/j;-><init>(Lqe/k;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lqe/k;->L:Lmm/j;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-class v2, Lre/c;

    invoke-static {p2, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    const-string v2, "get(\n            rv.cont\u2026int::class.java\n        )"

    invoke-static {p2, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lre/c;

    check-cast p2, Lgl/t;

    iget-object v2, p2, Lgl/t;->R0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lsf/b;

    iput-object v2, p0, Lqe/k;->y:Lsf/b;

    invoke-virtual {p2}, Lgl/t;->n0()Lre/g;

    move-result-object v2

    iput-object v2, p0, Lqe/k;->J:Lre/g;

    iget-object p2, p2, Lgl/t;->S0:Ljavax/inject/Provider;

    invoke-interface {p2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lsf/g;

    iput-object p2, p0, Lqe/k;->z:Lsf/g;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lqe/k;->I:Z

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 0

    iget-object p0, p0, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->h()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final b()V
    .locals 9

    iget-boolean v0, p0, Lqe/k;->k:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lqe/k;->C:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lqe/k;->f()V

    return-void

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [F

    iget v4, p0, Lqe/k;->A:F

    aput v4, v0, v1

    aput v3, v0, v2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x78

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    sget-object v1, Lje/b;->f:Lr8/a;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v1, Ly0/g1;

    const/16 v2, 0x8

    invoke-direct {v1, v2, v0, p0}, Ly0/g1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v1, Landroidx/recyclerview/widget/a0;

    invoke-direct {v1, p0}, Landroidx/recyclerview/widget/a0;-><init>(Lqe/k;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    iput-object v0, p0, Lqe/k;->q:Landroid/animation/ValueAnimator;

    return-void

    :cond_1
    iget-boolean v0, p0, Lqe/k;->G:Z

    const/4 v4, 0x0

    const-string v5, "targetView"

    if-eqz v0, :cond_6

    const-string v0, "dismiss cancel by key"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz v0, :cond_5

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lqe/k;->a()Z

    move-result v2

    invoke-static {v0, v2, v3}, Luh/a;->b0(Landroid/view/View;ZF)V

    invoke-virtual {p0}, Lqe/k;->c()Loe/a;

    move-result-object v0

    invoke-interface {v0}, Loe/a;->c()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz v0, :cond_2

    iget-object v2, p0, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v2, v0, v3}, Lqe/k;->e(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;F)V

    iget v0, p0, Lqe/k;->t:I

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    goto :goto_0

    :cond_2
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_3
    :goto_0
    invoke-virtual {p0}, Lqe/k;->f()V

    iput-boolean v1, p0, Lqe/k;->G:Z

    return-void

    :cond_4
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_5
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_6
    new-instance v0, Landroidx/dynamicanimation/animation/q;

    iget-object v1, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz v1, :cond_a

    iget-object v6, p0, Lqe/k;->H:Lne/e;

    invoke-direct {v0, v1, v6}, Landroidx/dynamicanimation/animation/q;-><init>(Landroid/view/View;Lne/e;)V

    iput-object v0, p0, Lqe/k;->n:Landroidx/dynamicanimation/animation/q;

    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    new-instance v6, Landroid/util/TypedValue;

    invoke-direct {v6}, Landroid/util/TypedValue;-><init>()V

    iget-object v7, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz v7, :cond_9

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const-string v8, "targetView.context.resources"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const v8, 0x7f070192

    invoke-virtual {v7, v8, v1, v2}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    const v8, 0x7f070191

    invoke-virtual {v7, v8, v6, v2}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    new-instance v7, Landroidx/dynamicanimation/animation/r;

    invoke-direct {v7, v3}, Landroidx/dynamicanimation/animation/r;-><init>(F)V

    invoke-virtual {v6}, Landroid/util/TypedValue;->getFloat()F

    move-result v3

    invoke-virtual {v7, v3}, Landroidx/dynamicanimation/animation/r;->a(F)V

    invoke-virtual {v1}, Landroid/util/TypedValue;->getFloat()F

    move-result v1

    invoke-virtual {v7, v1}, Landroidx/dynamicanimation/animation/r;->b(F)V

    iput-object v7, v0, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    iget-object v1, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v1

    iget-object v3, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz v3, :cond_7

    invoke-virtual {p0}, Lqe/k;->a()Z

    move-result v4

    invoke-static {v3, v4}, Luh/a;->I(Landroid/view/View;Z)F

    move-result v3

    new-instance v4, Lcom/honeyspace/ui/common/b;

    invoke-direct {v4, p0, v3, v1, v2}, Lcom/honeyspace/ui/common/b;-><init>(Ljava/lang/Object;FFI)V

    invoke-virtual {v0, v4}, Landroidx/dynamicanimation/animation/k;->b(Landroidx/dynamicanimation/animation/i;)V

    new-instance v1, Lne/d;

    invoke-direct {v1, v2, p0}, Lne/d;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/q;->i()V

    const-string v0, "dismiss cancel animation start"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_7
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_8
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_9
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_a
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method

.method public final c()Loe/a;
    .locals 0

    iget-object p0, p0, Lqe/k;->E:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Loe/a;

    return-object p0
.end method

.method public final d(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "ev"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lqe/k;->a()Z

    move-result v3

    iget-object v4, v0, Lqe/k;->h:Lqe/m;

    if-eqz v3, :cond_0

    move-object v3, v4

    check-cast v3, Lqe/p;

    iget-object v3, v3, Lqe/p;->m:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    goto :goto_0

    :cond_0
    move-object v3, v4

    check-cast v3, Lqe/p;

    iget-object v3, v3, Lqe/p;->m:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    :goto_0
    iget-object v5, v0, Lqe/k;->m:Landroid/view/VelocityTracker;

    invoke-virtual {v5, v2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v9, "targetView"

    const/high16 v10, 0x3f000000    # 0.5f

    const/4 v11, 0x2

    iget-object v12, v0, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-eq v2, v14, :cond_13

    if-eq v2, v11, :cond_1

    const/4 v1, 0x3

    if-eq v2, v1, :cond_13

    goto/16 :goto_f

    :cond_1
    int-to-float v2, v3

    iget v3, v0, Lqe/k;->j:F

    add-float/2addr v2, v3

    iget-boolean v3, v0, Lqe/k;->k:Z

    if-eqz v3, :cond_2

    invoke-virtual/range {p0 .. p0}, Lqe/k;->a()Z

    move-result v3

    if-eqz v3, :cond_3

    check-cast v4, Lqe/p;

    iget-object v3, v4, Lqe/p;->m:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    if-gtz v3, :cond_3

    goto :goto_1

    :cond_2
    invoke-virtual/range {p0 .. p0}, Lqe/k;->a()Z

    move-result v3

    if-eqz v3, :cond_3

    check-cast v4, Lqe/p;

    iget-object v3, v4, Lqe/p;->m:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    if-lez v3, :cond_3

    :goto_1
    move v3, v14

    goto :goto_2

    :cond_3
    move v3, v13

    :goto_2
    if-eqz v3, :cond_8

    const-string v3, "resetWhenDirectionChanged"

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, v0, Lqe/k;->x:Landroid/view/View;

    if-eqz v3, :cond_7

    invoke-virtual {v3, v7}, Landroid/view/View;->setTranslationY(F)V

    iget-object v3, v0, Lqe/k;->x:Landroid/view/View;

    if-eqz v3, :cond_6

    invoke-virtual {v3, v6}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual/range {p0 .. p0}, Lqe/k;->c()Loe/a;

    move-result-object v3

    invoke-interface {v3}, Loe/a;->c()Z

    move-result v3

    if-eqz v3, :cond_4

    iget v3, v0, Lqe/k;->t:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "reset: scroll to "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v3, v0, Lqe/k;->t:I

    invoke-virtual {v12, v3}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_4
    iget-boolean v3, v0, Lqe/k;->k:Z

    xor-int/2addr v3, v14

    iput-boolean v3, v0, Lqe/k;->k:Z

    iput-boolean v14, v0, Lqe/k;->l:Z

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.touchcontroller.RecentsViewOperation"

    invoke-static {v12, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v12

    check-cast v3, Lqe/b;

    invoke-interface {v3, v7}, Lqe/b;->b(F)V

    iget-boolean v3, v0, Lqe/k;->k:Z

    if-eqz v3, :cond_5

    goto :goto_3

    :cond_5
    invoke-static {v12}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    new-instance v3, Lqe/g;

    invoke-direct {v3, v0, v8}, Lqe/g;-><init>(Lqe/k;Lkotlin/coroutines/Continuation;)V

    const/16 v19, 0x3

    const/16 v20, 0x0

    move-object/from16 v18, v3

    invoke-static/range {v15 .. v20}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_3

    :cond_6
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_7
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_8
    :goto_3
    invoke-virtual/range {p0 .. p0}, Lqe/k;->a()Z

    move-result v3

    if-eqz v3, :cond_9

    iget-boolean v3, v0, Lqe/k;->k:Z

    if-nez v3, :cond_a

    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_4

    :cond_9
    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationX(F)V

    :cond_a
    :goto_4
    iget-boolean v3, v0, Lqe/k;->k:Z

    if-eqz v3, :cond_12

    iget-boolean v1, v0, Lqe/k;->C:Z

    if-eqz v1, :cond_b

    goto/16 :goto_f

    :cond_b
    sget-object v1, Lre/b;->f:Lre/b;

    if-eqz v1, :cond_11

    iget-object v1, v1, Lre/b;->b:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget-object v3, v0, Lqe/k;->x:Landroid/view/View;

    if-eqz v3, :cond_10

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    div-float/2addr v2, v1

    cmpl-float v1, v2, v6

    if-lez v1, :cond_c

    goto :goto_5

    :cond_c
    move v6, v2

    :goto_5
    cmpg-float v1, v6, v7

    if-gez v1, :cond_d

    goto :goto_6

    :cond_d
    move v7, v6

    :goto_6
    iput v7, v0, Lqe/k;->A:F

    invoke-static {v12}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lqe/d;

    invoke-direct {v4, v0, v8}, Lqe/d;-><init>(Lqe/k;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget v1, v0, Lqe/k;->A:F

    cmpl-float v1, v1, v10

    if-ltz v1, :cond_e

    move v13, v14

    :cond_e
    iget-boolean v1, v0, Lqe/k;->B:Z

    if-eq v1, v13, :cond_24

    iput-boolean v13, v0, Lqe/k;->B:Z

    iget-object v0, v0, Lqe/k;->x:Landroid/view/View;

    if-eqz v0, :cond_f

    invoke-virtual {v0, v14, v14}, Landroid/view/View;->performHapticFeedback(II)Z

    goto/16 :goto_f

    :cond_f
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_10
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_11
    const-string v0, "instance"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_12
    invoke-virtual/range {p0 .. p0}, Lqe/k;->c()Loe/a;

    move-result-object v3

    invoke-interface {v3, v1, v2}, Loe/a;->e(Landroid/view/View;F)V

    invoke-virtual/range {p0 .. p0}, Lqe/k;->g()V

    goto/16 :goto_f

    :cond_13
    const/16 v1, 0x3e8

    invoke-virtual {v5, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    iget-boolean v1, v0, Lqe/k;->k:Z

    if-eqz v1, :cond_14

    iget-boolean v1, v0, Lqe/k;->C:Z

    if-eqz v1, :cond_14

    invoke-virtual/range {p0 .. p0}, Lqe/k;->f()V

    goto/16 :goto_f

    :cond_14
    invoke-virtual/range {p0 .. p0}, Lqe/k;->a()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual {v5}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v1

    goto :goto_7

    :cond_15
    invoke-virtual {v5}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v1

    :goto_7
    invoke-virtual/range {p0 .. p0}, Lqe/k;->a()Z

    move-result v2

    if-eqz v2, :cond_17

    iget-object v2, v0, Lqe/k;->x:Landroid/view/View;

    if-eqz v2, :cond_16

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    goto :goto_8

    :cond_16
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_17
    iget-object v2, v0, Lqe/k;->x:Landroid/view/View;

    if-eqz v2, :cond_26

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    :goto_8
    int-to-float v2, v2

    mul-float/2addr v2, v10

    int-to-float v3, v3

    iget v4, v0, Lqe/k;->j:F

    add-float/2addr v3, v4

    iget v4, v0, Lqe/k;->s:I

    const/4 v5, -0x1

    if-ne v4, v5, :cond_18

    move v4, v13

    goto :goto_9

    :cond_18
    invoke-virtual {v12}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.touchcontroller.ItemTouchHelperListener"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lqe/a;

    iget v5, v0, Lqe/k;->s:I

    check-cast v4, Lie/u0;

    invoke-virtual {v4, v5}, Lie/u0;->c(I)Z

    move-result v4

    :goto_9
    iget-boolean v5, v0, Lqe/k;->k:Z

    iget-boolean v6, v0, Lqe/k;->l:Z

    iget v7, v0, Lqe/k;->A:F

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v15, "onDragEnd() => isSwipeDown: "

    invoke-direct {v8, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", dirChanged: "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", velocity: "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", threshold: "

    const-string v6, ", delta: "

    invoke-static {v8, v1, v5, v2, v6}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, ", currentProgress: "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v5, v0, Lqe/k;->k:Z

    const/high16 v6, 0x44fa0000    # 2000.0f

    if-eqz v5, :cond_1d

    iget v2, v0, Lqe/k;->A:F

    cmpg-float v3, v2, v10

    if-gez v3, :cond_19

    cmpg-float v1, v1, v6

    if-gez v1, :cond_19

    move v1, v14

    goto :goto_a

    :cond_19
    move v1, v13

    :goto_a
    if-eqz v1, :cond_1a

    invoke-virtual/range {p0 .. p0}, Lqe/k;->b()V

    goto/16 :goto_e

    :cond_1a
    iget-object v1, v0, Lqe/k;->x:Landroid/view/View;

    if-eqz v1, :cond_1c

    check-cast v1, Lqe/l;

    check-cast v1, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getRecentsView()Lie/f;

    move-result-object v3

    if-eqz v3, :cond_1b

    invoke-virtual {v3, v1}, Lie/f;->a(Landroid/view/View;)V

    :cond_1b
    new-array v3, v11, [F

    aput v2, v3, v13

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v3, v14

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    const-wide/16 v3, 0x78

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    sget-object v3, Lje/b;->f:Lr8/a;

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v3, Ly0/g1;

    const/4 v4, 0x7

    invoke-direct {v3, v4, v1, v2}, Ly0/g1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v3, Landroidx/appcompat/widget/e;

    const/16 v4, 0xb

    invoke-direct {v3, v4, v1}, Landroidx/appcompat/widget/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    invoke-static {v12}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lqe/e;

    const/4 v1, 0x0

    invoke-direct {v8, v0, v1}, Lqe/e;-><init>(Lqe/k;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto/16 :goto_e

    :cond_1c
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_1d
    iget-boolean v5, v0, Lqe/k;->G:Z

    if-nez v5, :cond_1f

    if-nez v4, :cond_1f

    const/4 v4, 0x0

    cmpl-float v4, v1, v4

    if-gtz v4, :cond_1f

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v6

    if-gez v1, :cond_1e

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1e

    goto :goto_b

    :cond_1e
    move v1, v13

    goto :goto_c

    :cond_1f
    :goto_b
    move v1, v14

    :goto_c
    if-eqz v1, :cond_20

    invoke-virtual/range {p0 .. p0}, Lqe/k;->b()V

    iput-boolean v13, v0, Lqe/k;->K:Z

    goto/16 :goto_e

    :cond_20
    iget-object v1, v0, Lqe/k;->x:Landroid/view/View;

    if-eqz v1, :cond_25

    invoke-virtual/range {p0 .. p0}, Lqe/k;->a()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v2

    goto :goto_d

    :cond_21
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    :goto_d
    neg-int v2, v2

    new-array v3, v14, [Landroid/animation/PropertyValuesHolder;

    sget-object v4, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v5, v11, [F

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v6

    aput v6, v5, v13

    const/4 v6, 0x0

    aput v6, v5, v14

    invoke-static {v4, v5}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    aput-object v4, v3, v13

    invoke-static {v1, v3}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v3

    const-string v4, "ofPropertyValuesHolder(\n\u2026ha, HIDE_ALPHA)\n        )"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v4, 0x12c

    invoke-virtual {v3, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    sget-object v6, Lje/b;->i:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {v3, v6}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iput-object v3, v0, Lqe/k;->o:Landroid/animation/ObjectAnimator;

    new-instance v7, Lq6/b;

    invoke-direct {v7, v12, v1, v0}, Lq6/b;-><init>(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Lqe/k;)V

    invoke-virtual {v3, v7}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual/range {p0 .. p0}, Lqe/k;->c()Loe/a;

    move-result-object v7

    invoke-interface {v7}, Loe/a;->c()Z

    move-result v7

    if-eqz v7, :cond_22

    new-instance v7, Lqe/c;

    invoke-direct {v7, v2, v1, v0, v12}, Lqe/c;-><init>(ILandroid/view/View;Lqe/k;Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {v3, v7}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :cond_22
    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v7, "rv.context"

    invoke-static {v3, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v7, v14, [Ljava/lang/Object;

    invoke-virtual {v12, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v13

    new-instance v8, Ltf/d;

    invoke-direct {v8, v3}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance v3, Ltf/a;

    invoke-direct {v3}, Ltf/a;-><init>()V

    const-string v9, "Close an app"

    iput-object v9, v3, Ltf/a;->a:Ljava/lang/String;

    iput-object v7, v3, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v8, v3}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    sget-object v15, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-virtual/range {p0 .. p0}, Lqe/k;->a()Z

    move-result v3

    invoke-static {v1, v3}, Luh/a;->I(Landroid/view/View;Z)F

    move-result v1

    const/high16 v3, -0x3ee00000    # -10.0f

    add-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    int-to-float v2, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v16

    const/16 v17, 0x0

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v18

    const/16 v19, 0x0

    const/high16 v20, 0x3f800000    # 1.0f

    move-object/from16 v21, v6

    invoke-virtual/range {v15 .. v21}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapToRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result v1

    new-array v2, v11, [F

    aput v1, v2, v13

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v2, v14

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, v0, Lqe/k;->p:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_23

    long-to-float v3, v4

    int-to-float v4, v14

    sub-float/2addr v4, v1

    mul-float/2addr v4, v3

    float-to-long v3, v4

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, La7/g;

    const/16 v3, 0xc

    invoke-direct {v1, v3, v0}, La7/g;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v1, Landroidx/appcompat/widget/e;

    invoke-direct {v1, v3, v0}, Landroidx/appcompat/widget/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v2, v6}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    :cond_23
    :goto_e
    iput-boolean v13, v0, Lqe/k;->B:Z

    :cond_24
    :goto_f
    return-void

    :cond_25
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_26
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8
.end method

.method public final e(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;F)V
    .locals 11

    const-string v0, "recyclerView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lqe/k;->c()Loe/a;

    move-result-object v0

    invoke-interface {v0}, Loe/a;->c()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lqe/k;->c()Loe/a;

    move-result-object v0

    iget v1, p0, Lqe/k;->s:I

    iget v2, p0, Lqe/k;->t:I

    invoke-interface {v0, v1, v2}, Loe/a;->d(II)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p3, v0

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p3, v0}, Ljava/lang/Math;->min(FF)F

    move-result p3

    iget v0, p0, Lqe/k;->v:I

    if-nez v0, :cond_2

    return-void

    :cond_2
    iget v0, p0, Lqe/k;->w:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_3

    move v0, v1

    goto :goto_0

    :cond_3
    move v0, v2

    :goto_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_1

    :cond_4
    move-object v3, v4

    :goto_1
    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    sub-int/2addr v3, v1

    if-eqz v0, :cond_5

    iget v5, p0, Lqe/k;->s:I

    add-int/2addr v5, v1

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v5

    goto :goto_2

    :cond_5
    move v5, v2

    :goto_2
    if-eqz v0, :cond_6

    goto :goto_3

    :cond_6
    iget v0, p0, Lqe/k;->s:I

    sub-int/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    :goto_3
    if-gt v5, v3, :cond_e

    move v0, v5

    :goto_4
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v6

    if-eqz v6, :cond_d

    iget-object v7, v6, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v8, "it.itemView"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v8, p0, Lqe/k;->w:I

    if-ne v8, v1, :cond_7

    move v8, v1

    goto :goto_5

    :cond_7
    move v8, v2

    :goto_5
    if-ne v5, v3, :cond_8

    move-object v8, p2

    goto :goto_7

    :cond_8
    if-eqz v8, :cond_9

    add-int/lit8 v8, v0, 0x1

    goto :goto_6

    :cond_9
    add-int/lit8 v8, v0, -0x1

    :goto_6
    invoke-virtual {p1, v8}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v8

    if-eqz v8, :cond_a

    iget-object v8, v8, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    if-nez v8, :cond_b

    :cond_a
    move-object v8, v7

    :cond_b
    :goto_7
    invoke-virtual {p0}, Lqe/k;->c()Loe/a;

    move-result-object v9

    invoke-interface {v9, v7, v8}, Loe/a;->a(Landroid/view/View;Landroid/view/View;)I

    move-result v9

    invoke-virtual {p0}, Lqe/k;->c()Loe/a;

    move-result-object v10

    invoke-interface {v10, v7, v8}, Loe/a;->b(Landroid/view/View;Landroid/view/View;)F

    move-result v8

    int-to-float v9, v9

    mul-float/2addr v9, p3

    invoke-virtual {v7, v9}, Landroid/view/View;->setTranslationX(F)V

    mul-float/2addr v8, p3

    invoke-virtual {v7, v8}, Landroid/view/View;->setTranslationZ(F)V

    iget v8, p0, Lqe/k;->v:I

    if-eq v8, v1, :cond_d

    iget-object v8, p0, Lqe/k;->F:Lre/a;

    invoke-virtual {v7}, Landroid/view/View;->getTranslationX()F

    move-result v9

    invoke-virtual {v8, v7, v9}, Lre/a;->a(Landroid/view/View;F)F

    move-result v7

    instance-of v8, v6, Lse/r;

    if-eqz v8, :cond_c

    check-cast v6, Lse/r;

    goto :goto_8

    :cond_c
    move-object v6, v4

    :goto_8
    if-eqz v6, :cond_d

    invoke-virtual {v6, v7}, Lse/r;->q(F)V

    :cond_d
    if-eq v0, v3, :cond_e

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_e
    return-void
.end method

.method public final f()V
    .locals 8

    const-string v0, "resetViewAndValues"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lqe/f;

    const/4 v7, 0x0

    invoke-direct {v4, p0, v7}, Lqe/f;-><init>(Lqe/k;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v1, p0, Lqe/k;->x:Landroid/view/View;

    const-string v2, "targetView"

    if-eqz v1, :cond_5

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setTranslationZ(F)V

    invoke-virtual {p0}, Lqe/k;->c()Loe/a;

    move-result-object v1

    invoke-interface {v1}, Loe/a;->c()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz v1, :cond_4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v4}, Landroid/view/View;->setAlpha(F)V

    iget-object v1, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lqe/k;->a()Z

    move-result v2

    invoke-static {v1, v2, v3}, Luh/a;->b0(Landroid/view/View;ZF)V

    const/4 v1, -0x1

    iput v1, p0, Lqe/k;->s:I

    iput v1, p0, Lqe/k;->t:I

    iput v1, p0, Lqe/k;->u:I

    iput v1, p0, Lqe/k;->v:I

    iput v1, p0, Lqe/k;->w:I

    iput v1, p0, Lqe/k;->r:I

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_2

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v2, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    if-eqz v2, :cond_1

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationZ(F)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7
.end method

.method public final g()V
    .locals 11

    iget-object v0, p0, Lqe/k;->m:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    invoke-virtual {p0}, Lqe/k;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    :goto_0
    invoke-virtual {p0}, Lqe/k;->a()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "targetView"

    if-eqz v1, :cond_2

    iget-object v1, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    goto :goto_1

    :cond_1
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    iget-object v1, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    :goto_1
    neg-int v1, v1

    sget-object v4, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    iget-object v5, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz v5, :cond_5

    invoke-virtual {p0}, Lqe/k;->a()Z

    move-result v2

    invoke-static {v5, v2}, Luh/a;->I(Landroid/view/View;Z)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/4 v6, 0x0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    sget-object v10, Lje/b;->i:Landroid/view/animation/LinearInterpolator;

    invoke-virtual/range {v4 .. v10}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapToRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    const/high16 v4, 0x3f000000    # 0.5f

    if-gez v3, :cond_3

    cmpl-float v3, v1, v4

    if-lez v3, :cond_3

    iget-boolean v3, p0, Lqe/k;->K:Z

    if-nez v3, :cond_3

    sget v3, Lre/g;->k:I

    iget-object v5, p0, Lqe/k;->J:Lre/g;

    invoke-virtual {v5, v3}, Lre/g;->e(I)V

    const/4 v3, 0x1

    iput-boolean v3, p0, Lqe/k;->K:Z

    :cond_3
    cmpl-float v0, v0, v2

    if-lez v0, :cond_4

    cmpg-float v0, v1, v4

    if-gez v0, :cond_4

    iget-boolean v0, p0, Lqe/k;->K:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    iput-boolean v0, p0, Lqe/k;->K:Z

    :cond_4
    return-void

    :cond_5
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_6
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lqe/k;->i:Ljava/lang/String;

    return-object p0
.end method
