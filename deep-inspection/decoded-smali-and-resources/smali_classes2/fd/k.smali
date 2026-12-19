.class public final Lfd/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

.field public final h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;

.field public final i:Landroidx/viewpager2/widget/ViewPager2;

.field public final j:Lfd/c;

.field public final k:Z

.field public final l:Ljava/lang/String;

.field public final m:Ljava/util/ArrayList;

.field public n:Lfd/j;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;Landroidx/viewpager2/widget/ViewPager2;Lfd/y;Z)V
    .locals 1

    const-string v0, "viewModel"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfd/k;->e:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    iput-object p2, p0, Lfd/k;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;

    iput-object p3, p0, Lfd/k;->i:Landroidx/viewpager2/widget/ViewPager2;

    iput-object p4, p0, Lfd/k;->j:Lfd/c;

    iput-boolean p5, p0, Lfd/k;->k:Z

    const-string p1, "StackedWidgetEditAnimator"

    iput-object p1, p0, Lfd/k;->l:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lfd/k;->m:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/HoneyState;JZ)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    const-string v3, "state"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, Lfd/k;->m:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    iget-object v4, v0, Lfd/k;->e:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    iget-object v5, v4, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->v:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcd/c;

    const/4 v6, 0x1

    const/4 v7, 0x2

    if-eqz v5, :cond_5

    const/4 v8, 0x0

    iget-object v9, v0, Lfd/k;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;

    if-eqz v9, :cond_0

    invoke-virtual {v9}, Landroid/view/View;->getWidth()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto :goto_0

    :cond_0
    move-object v10, v8

    :goto_0
    if-eqz v9, :cond_1

    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    :cond_1
    new-array v11, v7, [I

    if-eqz v9, :cond_2

    invoke-virtual {v9, v11}, Landroid/view/View;->getLocationOnScreen([I)V

    :cond_2
    iget-object v5, v5, Lcd/c;->b:Lcd/d;

    iget v9, v5, Lcd/d;->i:I

    iget v15, v5, Lcd/d;->h:I

    new-instance v14, Lfd/j;

    const/4 v12, 0x0

    aget v13, v11, v12

    iget v12, v5, Lcd/d;->f:I

    sub-int/2addr v13, v12

    aget v11, v11, v6

    iget v12, v5, Lcd/d;->g:I

    sub-int/2addr v11, v12

    if-eqz v10, :cond_3

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    goto :goto_1

    :cond_3
    const/4 v10, 0x0

    :goto_1
    if-eqz v8, :cond_4

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    move/from16 v16, v8

    goto :goto_2

    :cond_4
    const/16 v16, 0x0

    :goto_2
    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->q()F

    move-result v4

    const/high16 v8, 0x3f800000    # 1.0f

    div-float v19, v8, v4

    iget v4, v5, Lcd/d;->l:I

    move-object v12, v14

    move-object v5, v14

    move v14, v11

    move v8, v15

    move v15, v10

    move/from16 v17, v9

    move/from16 v18, v8

    move/from16 v20, v4

    move-wide/from16 v21, p2

    invoke-direct/range {v12 .. v22}, Lfd/j;-><init>(IIIIIIFIJ)V

    iput-object v5, v0, Lfd/k;->n:Lfd/j;

    :cond_5
    new-array v4, v7, [F

    fill-array-data v4, :array_0

    invoke-static {v4}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v4

    new-instance v5, Lcom/honeyspace/transition/anim/d;

    const/4 v8, 0x4

    invoke-direct {v5, v0, v1, v8, v4}, Lcom/honeyspace/transition/anim/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v4, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v5, Lr8/j;

    const/4 v9, 0x7

    invoke-direct {v5, v9, v0, v1}, Lr8/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v5}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    sget-object v1, Lgd/a;->a:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {v4, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v9, 0x12c

    invoke-virtual {v4, v9, v10}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v5, Lfd/i;

    invoke-direct {v5, v4}, Lfd/i;-><init>(Landroid/animation/ValueAnimator;)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v4, v7, [F

    fill-array-data v4, :array_1

    invoke-static {v4}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v4

    new-instance v5, Lr8/c;

    invoke-direct {v5, v0, v4, v2, v8}, Lr8/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;ZI)V

    invoke-virtual {v4, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v5, Lka/m;

    invoke-direct {v5, v0, v2}, Lka/m;-><init>(Lfd/k;Z)V

    invoke-virtual {v4, v5}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v4, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v11, 0x0

    if-eqz v2, :cond_6

    goto :goto_3

    :cond_6
    move-wide v9, v11

    :goto_3
    invoke-virtual {v4, v9, v10}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    if-eqz v2, :cond_7

    const-wide/16 v11, 0xc8

    :cond_7
    invoke-virtual {v4, v11, v12}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Lfd/i;

    invoke-direct {v1, v4}, Lfd/i;-><init>(Landroid/animation/ValueAnimator;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lfd/k;->n:Lfd/j;

    if-eqz v1, :cond_8

    new-array v4, v7, [F

    fill-array-data v4, :array_2

    invoke-static {v4}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v4

    new-instance v5, Leb/a3;

    invoke-direct {v5, v0, v4, v2, v1}, Leb/a3;-><init>(Lfd/k;Landroid/animation/ValueAnimator;ZLfd/j;)V

    invoke-virtual {v4, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object v5, Lgd/a;->b:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v4, v5}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v7, 0x1c2

    invoke-virtual {v4, v7, v8}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v5, Lxb/k;

    invoke-direct {v5, v0, v2, v1, v6}, Lxb/k;-><init>(Lcom/honeyspace/common/log/LogTag;ZLjava/lang/Object;I)V

    invoke-virtual {v4, v5}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, Lfd/i;

    invoke-direct {v0, v4}, Lfd/i;-><init>(Landroid/animation/ValueAnimator;)V

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    return-void

    nop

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

.method public final b(FLfd/j;)V
    .locals 5

    iget-object v0, p0, Lfd/k;->i:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v2, p2, Lfd/j;->c:I

    iget v3, p2, Lfd/j;->e:I

    sub-int/2addr v3, v2

    int-to-float v3, v3

    mul-float/2addr v3, p1

    float-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v2, p2, Lfd/j;->f:I

    iget v3, p2, Lfd/j;->d:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p1

    float-to-int v2, v2

    add-int/2addr v3, v2

    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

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

    const/high16 v3, 0x3f800000    # 1.0f

    iget v4, p2, Lfd/j;->g:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, p1

    add-float/2addr v3, v4

    invoke-static {v2, v3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->setScale(Landroid/view/View;F)V

    goto :goto_0

    :cond_0
    iget v1, p2, Lfd/j;->a:I

    int-to-float v1, v1

    sget-object v2, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-virtual {v2, p1}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result v3

    mul-float/2addr v3, v1

    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationX(F)V

    iget v1, p2, Lfd/j;->b:I

    int-to-float v1, v1

    invoke-virtual {v2, p1}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p1

    mul-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    new-instance p1, Landroidx/picker/widget/g;

    const/4 v1, 0x6

    invoke-direct {p1, v1, p0, p2}, Landroidx/picker/widget/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Landroidx/viewpager2/widget/ViewPager2;->setPageTransformer(Lw3/m;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lfd/k;->l:Ljava/lang/String;

    return-object p0
.end method
