.class public abstract Leb/n1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Leb/i1;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Landroid/view/ViewGroup;

.field public final i:Lhb/i0;

.field public final j:Lcom/honeyspace/ui/common/iconview/IconView;

.field public final k:Landroid/view/View;

.field public final l:Ljava/util/ArrayList;

.field public m:Leb/m1;

.field public n:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Lhb/i0;Lcom/honeyspace/ui/common/iconview/IconView;Landroid/view/View;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "root"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leb/n1;->e:Landroid/content/Context;

    iput-object p2, p0, Leb/n1;->h:Landroid/view/ViewGroup;

    iput-object p3, p0, Leb/n1;->i:Lhb/i0;

    iput-object p4, p0, Leb/n1;->j:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p5, p0, Leb/n1;->k:Landroid/view/View;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Leb/n1;->l:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final b()V
    .locals 0

    invoke-virtual {p0}, Leb/n1;->m()V

    return-void
.end method

.method public c(Lcom/honeyspace/sdk/HoneyState;JZ)V
    .locals 1

    const-string v0, "state"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Leb/n1;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p0, p2, p3, p4}, Leb/n1;->i(JZ)V

    new-instance p2, Ly0/g1;

    const/4 p3, 0x4

    invoke-direct {p2, p3, p0, p1}, Ly0/g1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p2, p4}, Leb/n1;->j(Landroid/animation/ValueAnimator$AnimatorUpdateListener;Z)V

    return-void
.end method

.method public final d(JZ)V
    .locals 1

    iget-object v0, p0, Leb/n1;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p0, p1, p2, p3}, Leb/n1;->i(JZ)V

    new-instance p1, Leb/k1;

    const/4 p2, 0x0

    invoke-direct {p1, p3, p2, p0}, Leb/k1;-><init>(ZILjava/lang/Object;)V

    invoke-virtual {p0, p1, p3}, Leb/n1;->j(Landroid/animation/ValueAnimator$AnimatorUpdateListener;Z)V

    return-void
.end method

.method public final destroy()V
    .locals 1

    const-string v0, "destroy"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/n1;->m()V

    iget-object p0, p0, Leb/n1;->l:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final e(F)V
    .locals 10

    iget-object p0, p0, Leb/n1;->l:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Leb/l1;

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
    iget-object v4, v0, Leb/l1;->b:Leb/n1;

    iget-object v4, v4, Leb/n1;->m:Leb/m1;

    iget-object v0, v0, Leb/l1;->a:Landroid/animation/ValueAnimator;

    if-eqz v4, :cond_5

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide v5

    long-to-float v5, v5

    iget-wide v6, v4, Leb/m1;->e:J

    long-to-float v4, v6

    div-float/2addr v5, v4

    cmpl-float v6, v5, v1

    if-lez v6, :cond_2

    move v5, v1

    :cond_2
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getStartDelay()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-lez v6, :cond_3

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getStartDelay()J

    move-result-wide v6

    long-to-float v6, v6

    div-float/2addr v6, v4

    goto :goto_3

    :cond_3
    move v6, v3

    :goto_3
    div-float/2addr v2, v5

    sub-float/2addr v2, v6

    cmpg-float v4, v3, v2

    if-gez v4, :cond_4

    move v3, v2

    :cond_4
    cmpl-float v2, v1, v3

    if-lez v2, :cond_6

    move v1, v3

    goto :goto_4

    :cond_5
    move v1, v2

    :cond_6
    :goto_4
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setCurrentFraction(F)V

    goto :goto_0

    :cond_7
    return-void
.end method

.method public final g()V
    .locals 0

    return-void
.end method

.method public final h(Lcb/h;Landroid/util/Size;III[IJZ)V
    .locals 19

    move-object/from16 v0, p0

    move/from16 v1, p5

    iget-object v2, v0, Leb/n1;->j:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getHorizontalStyle()Z

    move-result v3

    div-int/lit8 v4, v1, 0x2

    const/4 v5, 0x2

    if-eqz v3, :cond_1

    move-object/from16 v6, p1

    iget-boolean v6, v6, Lcb/h;->o:Z

    if-eqz v6, :cond_0

    invoke-virtual {v2}, Landroid/view/View;->getPaddingEnd()I

    move-result v6

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Landroid/view/View;->getPaddingStart()I

    move-result v6

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v6

    sub-int/2addr v6, v1

    div-int/2addr v6, v5

    :goto_0
    if-eqz v3, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v3

    sub-int/2addr v3, v1

    div-int/2addr v3, v5

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    :goto_1
    new-array v7, v5, [I

    invoke-virtual/range {p2 .. p2}, Landroid/util/Size;->getWidth()I

    move-result v8

    div-int/2addr v8, v5

    sub-int/2addr v8, v4

    add-int v8, v8, p3

    const/4 v9, 0x0

    aput v8, v7, v9

    invoke-virtual/range {p2 .. p2}, Landroid/util/Size;->getHeight()I

    move-result v8

    div-int/2addr v8, v5

    sub-int/2addr v8, v4

    add-int v8, v8, p4

    const/4 v4, 0x1

    aput v8, v7, v4

    new-instance v5, Leb/m1;

    aget v10, p6, v9

    aget v7, v7, v9

    sub-int/2addr v10, v7

    add-int v11, v10, v6

    aget v6, p6, v4

    sub-int/2addr v6, v8

    add-int v12, v6, v3

    int-to-float v1, v1

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float/2addr v1, v3

    invoke-virtual/range {p2 .. p2}, Landroid/util/Size;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float v13, v1, v3

    invoke-virtual/range {p2 .. p2}, Landroid/util/Size;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v14, v1, v3

    new-instance v1, Landroid/graphics/Point;

    invoke-virtual {v2}, Landroid/view/View;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {v2}, Landroid/view/View;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-direct {v1, v3, v2}, Landroid/graphics/Point;-><init>(II)V

    if-eqz p9, :cond_3

    iget-object v2, v0, Leb/n1;->i:Lhb/i0;

    invoke-virtual {v2}, Lhb/i0;->Y()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->CONTENT:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-interface {v2, v3}, Lcom/honeyspace/sdk/HoneySystemController;->isRunning(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)Z

    move-result v2

    if-eqz v2, :cond_3

    move/from16 v18, v4

    goto :goto_2

    :cond_3
    move/from16 v18, v9

    :goto_2
    move-object v10, v5

    move-wide/from16 v15, p7

    move-object/from16 v17, v1

    invoke-direct/range {v10 .. v18}, Leb/m1;-><init>(IIFFJLandroid/graphics/Point;Z)V

    iput-object v5, v0, Leb/n1;->m:Leb/m1;

    return-void
.end method

.method public final i(JZ)V
    .locals 15

    move-object v6, p0

    move/from16 v7, p3

    const/4 v0, 0x0

    iget-object v1, v6, Leb/n1;->j:Lcom/honeyspace/ui/common/iconview/IconView;

    if-nez v7, :cond_3

    iget-object v2, v6, Leb/n1;->m:Leb/m1;

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    iget-object v2, v2, Leb/m1;->f:Landroid/graphics/Point;

    if-eqz v2, :cond_0

    new-instance v4, Landroid/graphics/Point;

    invoke-virtual {v1}, Landroid/view/View;->getX()F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v8

    float-to-int v8, v8

    invoke-direct {v4, v5, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v2, v4}, Landroid/graphics/Point;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move v3, v0

    :cond_2
    :goto_1
    if-eqz v3, :cond_4

    :cond_3
    invoke-virtual/range {p0 .. p3}, Leb/n1;->l(JZ)V

    :cond_4
    iget-object v2, v6, Leb/n1;->i:Lhb/i0;

    iget-object v2, v2, Lhb/i0;->H:Lcb/h;

    if-eqz v2, :cond_7

    invoke-virtual {p0}, Leb/n1;->m()V

    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, v6, Leb/n1;->e:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v3, v6, Leb/n1;->n:Landroid/widget/ImageView;

    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v3, v6, Leb/n1;->n:Landroid/widget/ImageView;

    if-eqz v3, :cond_6

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_5

    const/4 v4, 0x7

    invoke-static {v1, v0, v0, v4}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_6
    iget-object v0, v6, Leb/n1;->n:Landroid/widget/ImageView;

    invoke-virtual {p0, v2}, Leb/n1;->k(Lcb/h;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    iget-object v2, v6, Leb/n1;->h:Landroid/view/ViewGroup;

    invoke-virtual {v2, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    iget-object v3, v6, Leb/n1;->m:Leb/m1;

    iget-object v8, v6, Leb/n1;->l:Ljava/util/ArrayList;

    const-wide/16 v9, 0x15e

    const/4 v11, 0x2

    if-eqz v3, :cond_8

    new-array v0, v11, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v12

    new-instance v13, Leb/j1;

    const/4 v5, 0x0

    move-object v0, v13

    move-object v1, p0

    move/from16 v2, p3

    move-object v4, v12

    invoke-direct/range {v0 .. v5}, Leb/j1;-><init>(Leb/n1;ZLeb/m1;Landroid/animation/ValueAnimator;I)V

    invoke-virtual {v12, v13}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object v0, Lgb/a;->c:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v12, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v12, v9, v10}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v0, Leb/l1;

    invoke-direct {v0, p0, v12}, Leb/l1;-><init>(Leb/n1;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    iget-object v3, v6, Leb/n1;->m:Leb/m1;

    if-eqz v3, :cond_b

    new-instance v12, Leb/l1;

    new-array v0, v11, [F

    fill-array-data v0, :array_1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v13

    new-instance v14, Leb/j1;

    const/4 v5, 0x1

    move-object v0, v14

    move-object v1, p0

    move/from16 v2, p3

    move-object v4, v13

    invoke-direct/range {v0 .. v5}, Leb/j1;-><init>(Leb/n1;ZLeb/m1;Landroid/animation/ValueAnimator;I)V

    invoke-virtual {v13, v14}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object v0, Lgb/a;->c:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v13, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v13, v9, v10}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-direct {v12, p0, v13}, Leb/l1;-><init>(Leb/n1;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Leb/l1;

    new-array v1, v11, [F

    fill-array-data v1, :array_2

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    new-instance v2, Lr8/c;

    invoke-direct {v2, p0, v7, v1}, Lr8/c;-><init>(Leb/n1;ZLandroid/animation/ValueAnimator;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object v2, Lgb/a;->a:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    if-eqz v7, :cond_9

    const-wide/16 v2, 0x0

    goto :goto_3

    :cond_9
    const-wide/16 v2, 0x96

    :goto_3
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    if-eqz v7, :cond_a

    const-wide/16 v2, 0x3c

    goto :goto_4

    :cond_a
    const-wide/16 v2, 0xc8

    :goto_4
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-direct {v0, p0, v1}, Leb/l1;-><init>(Leb/n1;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b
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

    :array_2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final j(Landroid/animation/ValueAnimator$AnimatorUpdateListener;Z)V
    .locals 2

    iget-object v0, p0, Leb/n1;->l:Ljava/util/ArrayList;

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object p1, Lgb/a;->a:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {v1, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    if-eqz p2, :cond_0

    const-wide/16 p1, 0x28

    goto :goto_0

    :cond_0
    const-wide/16 p1, 0x0

    :goto_0
    invoke-virtual {v1, p1, p2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    const-wide/16 p1, 0xc8

    invoke-virtual {v1, p1, p2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance p1, Leb/l1;

    invoke-direct {p1, p0, v1}, Leb/l1;-><init>(Leb/n1;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public abstract k(Lcb/h;)Landroid/widget/FrameLayout$LayoutParams;
.end method

.method public abstract l(JZ)V
.end method

.method public final m()V
    .locals 1

    iget-object v0, p0, Leb/n1;->n:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Leb/n1;->n:Landroid/widget/ImageView;

    return-void
.end method
