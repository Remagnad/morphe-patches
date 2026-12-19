.class public final Leb/h3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Leb/i1;


# instance fields
.field public final e:Landroid/view/View;

.field public final h:Lcom/honeyspace/ui/common/iconview/IconView;

.field public final i:Lhb/i0;

.field public final j:Lqh/a;

.field public final k:Ljava/util/ArrayList;

.field public l:Leb/g3;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/honeyspace/ui/common/iconview/IconView;Lhb/i0;Lqh/a;)V
    .locals 1

    const-string v0, "container"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "position"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leb/h3;->e:Landroid/view/View;

    iput-object p2, p0, Leb/h3;->h:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p3, p0, Leb/h3;->i:Lhb/i0;

    iput-object p4, p0, Leb/h3;->j:Lqh/a;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Leb/h3;->k:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 0

    const-string p0, "honeyState"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final b()V
    .locals 0

    return-void
.end method

.method public final c(Lcom/honeyspace/sdk/HoneyState;JZ)V
    .locals 1

    const-string v0, "state"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2, p3, p4}, Leb/h3;->h(JZ)V

    return-void
.end method

.method public final d(JZ)V
    .locals 0

    invoke-virtual {p0, p1, p2, p3}, Leb/h3;->h(JZ)V

    return-void
.end method

.method public final destroy()V
    .locals 0

    iget-object p0, p0, Leb/h3;->k:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final e(F)V
    .locals 7

    iget-object p0, p0, Leb/h3;->k:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Leb/f3;

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, p1, v1

    if-lez v2, :cond_0

    move v2, v1

    goto :goto_1

    :cond_0
    move v2, p1

    :goto_1
    const/4 v3, 0x0

    cmpg-float v4, v3, v2

    if-gez v4, :cond_1

    goto :goto_2

    :cond_1
    move v2, v3

    :goto_2
    iget-object v3, v0, Leb/f3;->b:Leb/h3;

    iget-object v3, v3, Leb/h3;->l:Leb/g3;

    iget-object v0, v0, Leb/f3;->a:Landroid/animation/ValueAnimator;

    if-eqz v3, :cond_4

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide v4

    long-to-float v4, v4

    iget-wide v5, v3, Leb/g3;->a:J

    long-to-float v3, v5

    div-float/2addr v4, v3

    cmpl-float v3, v4, v1

    if-lez v3, :cond_2

    move v4, v1

    :cond_2
    cmpl-float v3, v2, v4

    if-lez v3, :cond_3

    goto :goto_3

    :cond_3
    div-float/2addr v2, v4

    :cond_4
    move v1, v2

    :goto_3
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setCurrentFraction(F)V

    goto :goto_0

    :cond_5
    return-void
.end method

.method public final f(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 1

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Leb/h3;->i:Lhb/i0;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, v0}, Lhb/i0;->n(Lcom/honeyspace/sdk/HoneyState;F)V

    return-void
.end method

.method public final g()V
    .locals 0

    return-void
.end method

.method public final h(JZ)V
    .locals 21

    move-object/from16 v0, p0

    move/from16 v1, p3

    iget-object v2, v0, Leb/h3;->k:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v3, v0, Leb/h3;->i:Lhb/i0;

    iget-object v4, v3, Lhb/i0;->H:Lcb/h;

    const/4 v5, 0x2

    if-eqz v4, :cond_4

    new-array v7, v5, [I

    iget-object v6, v0, Leb/h3;->h:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v6, v7}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {v3}, Lhb/i0;->f0()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_0

    invoke-virtual {v3}, Lhb/i0;->S0()Z

    move-result v8

    if-eqz v8, :cond_1

    :cond_0
    iget v3, v3, Lhb/i0;->P:I

    const/4 v8, 0x7

    if-ne v3, v8, :cond_2

    :cond_1
    move v3, v9

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    new-instance v14, Leb/c4;

    new-instance v8, Landroid/util/Size;

    iget-object v10, v4, Lcb/h;->t:Lcb/i;

    iget v11, v10, Lcb/i;->b:I

    iget v12, v10, Lcb/i;->c:I

    invoke-direct {v8, v11, v12}, Landroid/util/Size;-><init>(II)V

    new-instance v11, Landroid/util/Size;

    invoke-virtual {v10}, Lcb/i;->d()I

    move-result v12

    invoke-virtual {v10}, Lcb/i;->c()I

    move-result v13

    invoke-direct {v11, v12, v13}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v4}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v12

    invoke-virtual {v12}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object v12

    iget-object v13, v0, Leb/h3;->h:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v10}, Lcb/i;->v()I

    move-result v16

    invoke-virtual {v10}, Lcb/i;->w()I

    move-result v17

    invoke-virtual {v6}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v10, 0x7f0705c6

    invoke-virtual {v6, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v18

    iget-boolean v10, v4, Lcb/h;->o:Z

    invoke-virtual {v4}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v19

    iget-object v6, v4, Lcb/h;->e:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v15, 0x7f090170

    iget v5, v4, Lcb/h;->p:I

    invoke-virtual {v6, v15, v5, v9}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v5

    float-to-int v5, v5

    move-object v6, v14

    move-object v9, v11

    move v15, v10

    move-object v10, v12

    move-object v11, v13

    move/from16 v12, v16

    move/from16 v13, v17

    move-object/from16 v20, v2

    move-object v2, v14

    move/from16 v14, v18

    const/4 v1, 0x0

    move-object/from16 v16, v19

    move/from16 v17, v5

    invoke-direct/range {v6 .. v17}, Leb/c4;-><init>([ILandroid/util/Size;Landroid/util/Size;Landroid/graphics/Rect;Lcom/honeyspace/ui/common/iconview/IconView;IIIZLandroid/graphics/Insets;I)V

    iget-object v5, v0, Leb/h3;->j:Lqh/a;

    iget-boolean v6, v4, Lcb/h;->n:Z

    invoke-virtual {v5, v6, v2, v3, v1}, Lqh/a;->t(ZLeb/c4;ZZ)Leb/b4;

    move-result-object v1

    iget-object v2, v0, Leb/h3;->e:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    const-string v5, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v3, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    iget-boolean v4, v4, Lcb/h;->o:Z

    if-eqz v4, :cond_3

    iget v4, v1, Leb/b4;->b:I

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    goto :goto_1

    :cond_3
    iget v4, v1, Leb/b4;->b:I

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    :goto_1
    iget v4, v1, Leb/b4;->a:I

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget v3, v1, Leb/b4;->d:F

    invoke-virtual {v2, v3}, Landroid/view/View;->setPivotX(F)V

    iget v1, v1, Leb/b4;->c:F

    invoke-virtual {v2, v1}, Landroid/view/View;->setPivotY(F)V

    new-instance v1, Leb/g3;

    move-wide/from16 v2, p1

    move/from16 v4, p3

    invoke-direct {v1, v2, v3, v4}, Leb/g3;-><init>(JZ)V

    iput-object v1, v0, Leb/h3;->l:Leb/g3;

    const/4 v1, 0x2

    goto :goto_2

    :cond_4
    move v4, v1

    move-object/from16 v20, v2

    move v1, v5

    :goto_2
    new-array v2, v1, [F

    fill-array-data v2, :array_0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    new-instance v2, Leb/e3;

    invoke-direct {v2, v0, v4, v1}, Leb/e3;-><init>(Leb/h3;ZLandroid/animation/ValueAnimator;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object v2, Lgb/a;->f:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v2, Leb/f3;

    invoke-direct {v2, v0, v1}, Leb/f3;-><init>(Leb/h3;Landroid/animation/ValueAnimator;)V

    move-object/from16 v1, v20

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_1

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    new-instance v3, Leb/e3;

    invoke-direct {v3, v4, v2, v0}, Leb/e3;-><init>(ZLandroid/animation/ValueAnimator;Leb/h3;)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object v3, Lgb/a;->a:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v3, 0x15e

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v3, Leb/f3;

    invoke-direct {v3, v0, v2}, Leb/f3;-><init>(Leb/h3;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
