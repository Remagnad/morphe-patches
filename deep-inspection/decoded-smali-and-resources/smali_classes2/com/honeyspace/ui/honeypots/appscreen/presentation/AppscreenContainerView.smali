.class public final Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/drag/DragAnimationOperator;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Ljava/lang/String;

.field public h:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

.field public final i:Ljava/util/ArrayList;

.field public j:Lcom/honeyspace/ui/common/touch/TouchController;

.field public k:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public l:Landroid/animation/AnimatorSet;

.field public final m:Landroid/graphics/PointF;

.field public preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public saLogging:Lta/d;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "AppscreenContainerView"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->e:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->i:Ljava/util/ArrayList;

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->m:Landroid/graphics/PointF;

    return-void
.end method

.method public static a(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragVIProvider;Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;Landroid/graphics/PointF;ZLcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;Landroid/graphics/PointF;Landroid/animation/ValueAnimator;)V
    .locals 2

    const-string v0, "$dragView"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$dragScale"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$targetCenterPointF"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$parent"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragVIProvider;->getFromValueF()F

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragVIProvider;->getFromValueF()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragVIProvider;->getToValueF()F

    move-result p1

    sub-float/2addr v1, p1

    invoke-virtual {p7}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    mul-float/2addr p1, v1

    sub-float/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleY(F)V

    invoke-direct {p2}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->getDragLocationPointF()Landroid/graphics/PointF;

    move-result-object p1

    if-eqz p6, :cond_0

    iget p2, p1, Landroid/graphics/PointF;->x:F

    iget p7, p6, Landroid/graphics/PointF;->x:F

    add-float/2addr p2, p7

    iput p2, p1, Landroid/graphics/PointF;->x:F

    iget p2, p1, Landroid/graphics/PointF;->y:F

    iget p6, p6, Landroid/graphics/PointF;->y:F

    add-float/2addr p2, p6

    iput p2, p1, Landroid/graphics/PointF;->y:F

    :cond_0
    iget p2, p1, Landroid/graphics/PointF;->x:F

    iget p6, p3, Landroid/graphics/PointF;->x:F

    sub-float/2addr p2, p6

    if-eqz p4, :cond_1

    invoke-virtual {p5}, Landroid/view/View;->getWidth()I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p5

    int-to-float p5, p5

    add-float/2addr p2, p5

    sub-float/2addr p4, p2

    neg-float p2, p4

    :cond_1
    invoke-virtual {p0, p2}, Landroid/view/View;->setTranslationX(F)V

    iget p1, p1, Landroid/graphics/PointF;->y:F

    iget p2, p3, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, p2

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method public static b(Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;Landroid/graphics/PointF;FLandroid/view/View;ZLcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;FLandroid/graphics/PointF;Landroid/animation/ValueAnimator;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$targetCenterPointF"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$dragView"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$parent"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->getDragLocationPointF()Landroid/graphics/PointF;

    move-result-object p0

    if-eqz p7, :cond_0

    iget v0, p0, Landroid/graphics/PointF;->x:F

    iget v1, p7, Landroid/graphics/PointF;->x:F

    add-float/2addr v0, v1

    iput v0, p0, Landroid/graphics/PointF;->x:F

    iget v0, p0, Landroid/graphics/PointF;->y:F

    iget p7, p7, Landroid/graphics/PointF;->y:F

    add-float/2addr v0, p7

    iput v0, p0, Landroid/graphics/PointF;->y:F

    :cond_0
    iget p7, p0, Landroid/graphics/PointF;->x:F

    iget v0, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr p7, v0

    sub-float/2addr p7, p2

    invoke-virtual {p8}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p7

    if-eqz p4, :cond_1

    invoke-virtual {p5}, Landroid/view/View;->getWidth()I

    move-result p4

    int-to-float p4, p4

    add-float/2addr p2, v0

    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result p5

    int-to-float p5, p5

    add-float/2addr p2, p5

    sub-float/2addr p4, p2

    neg-float p2, p4

    goto :goto_0

    :cond_1
    add-float/2addr p2, v0

    :goto_0
    invoke-virtual {p3, p2}, Landroid/view/View;->setTranslationX(F)V

    iget p0, p0, Landroid/graphics/PointF;->y:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr p0, p1

    sub-float/2addr p0, p6

    invoke-virtual {p8}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    mul-float/2addr p1, p0

    add-float/2addr p1, p6

    invoke-virtual {p3, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method private final getDragLocationPointF()Landroid/graphics/PointF;
    .locals 2

    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->getDownTouchRawPos()Landroid/graphics/PointF;

    move-result-object v1

    iget v1, v1, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->getDownTouchRawPos()Landroid/graphics/PointF;

    move-result-object p0

    iget p0, p0, Landroid/graphics/PointF;->y:F

    invoke-direct {v0, v1, p0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method private final getMoreButton()Landroid/view/View;
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->e()Z

    move-result v0

    const v1, 0x7f0a0333

    if-eqz v0, :cond_0

    const v0, 0x7f0a0334

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :cond_1
    :goto_0
    return-object v0
.end method

.method private final getSearchBar()Landroid/view/View;
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->e()Z

    move-result v0

    const v1, 0x7f0a0091

    if-eqz v0, :cond_0

    const v0, 0x7f0a0092

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :cond_1
    :goto_0
    return-object v0
.end method

.method private final getSearchBarClickListener()Lra/b;
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->getSearchBar()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->e()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {v0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Loa/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Loa/c;->m:Lra/b;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Loa/a;

    if-eqz p0, :cond_2

    iget-object p0, p0, Loa/a;->l:Lra/b;

    goto :goto_0

    :cond_1
    invoke-static {v0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Loa/a;

    if-eqz p0, :cond_2

    iget-object p0, p0, Loa/a;->l:Lra/b;

    :goto_0
    move-object v1, p0

    :cond_2
    return-object v1
.end method


# virtual methods
.method public final c(Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->j:Lcom/honeyspace/ui/common/touch/TouchController;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "findActiveTouchController ev = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->i:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/touch/TouchController;

    invoke-interface {v2, p1}, Lcom/honeyspace/ui/common/touch/TouchController;->onControllerInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "founded touch controller : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v0, v2

    :cond_1
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->j:Lcom/honeyspace/ui/common/touch/TouchController;

    if-eqz v0, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final d(Landroid/view/View;Landroid/graphics/PointF;Lcom/honeyspace/ui/common/drag/DragVIProvider;Landroid/graphics/PointF;)Landroid/animation/ValueAnimator;
    .locals 13

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/ui/common/drag/DragVIProvider;->getDuration()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/ui/common/drag/DragVIProvider;->getInterpolator()Landroid/view/animation/PathInterpolator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutDirection()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    move v9, v3

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    move v9, v2

    :goto_0
    new-instance v2, Lra/d;

    const/4 v12, 0x0

    move-object v4, v2

    move-object v5, p1

    move-object/from16 v6, p3

    move-object v7, p0

    move-object v8, p2

    move-object v10, p0

    move-object/from16 v11, p4

    invoke-direct/range {v4 .. v12}, Lra/d;-><init>(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragVIProvider;Landroid/widget/FrameLayout;Landroid/graphics/PointF;ZLandroid/widget/FrameLayout;Landroid/graphics/PointF;I)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v2, Lr8/j;

    move-object v4, p1

    invoke-direct {v2, v3, v1, p1}, Lr8/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final dispatchDragEvent(Landroid/view/DragEvent;)Z
    .locals 3

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->getDownTouchRawPos()Landroid/graphics/PointF;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->dispatchDragEvent(Landroid/view/DragEvent;)Z

    move-result p0

    return p0
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->k:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->handleKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_1
    const-string p0, "quickOptionUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    sget-object v2, Lcom/honeyspace/ui/common/util/MotionEventUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/MotionEventUtils;

    invoke-virtual {v2, p1}, Lcom/honeyspace/ui/common/util/MotionEventUtils;->isSPenButtonPressed(Landroid/view/MotionEvent;)Z

    move-result v2

    if-ne v2, v0, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz v2, :cond_1

    const-string p1, "dispatchTouchEvent return SPen button pressed"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_1
    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->k:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    const/4 v4, 0x2

    invoke-static {v2, p1, v1, v4, v3}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->handleTouchEvent$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Landroid/view/MotionEvent;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v1

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->isDragAnimRunning()Z

    move-result v1

    if-nez v1, :cond_3

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->getDownTouchRawPos()Landroid/graphics/PointF;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/PointF;->set(FF)V

    :cond_3
    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    return v0

    :cond_4
    const-string p0, "quickOptionUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public final e()Z
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final finish()V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->l:Landroid/animation/AnimatorSet;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_0
    return-void
.end method

.method public final getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "accessibilityUtils"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getDescendantFocusability()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->h:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

    if-eqz v0, :cond_1

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->C:Z

    if-nez v0, :cond_0

    invoke-super {p0}, Landroid/view/ViewGroup;->getDescendantFocusability()I

    move-result p0

    return p0

    :cond_0
    const/high16 p0, 0x60000

    return p0

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getDownTouchRawPos()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->m:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "preferenceDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getSaLogging()Lta/d;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->saLogging:Lta/d;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "saLogging"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final isDragAnimRunning()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->l:Landroid/animation/AnimatorSet;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    sget-object v2, Lcom/honeyspace/ui/common/util/MotionEventUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/MotionEventUtils;

    invoke-virtual {v2, p1}, Lcom/honeyspace/ui/common/util/MotionEventUtils;->isSPenButtonPressed(Landroid/view/MotionEvent;)Z

    move-result v2

    if-ne v2, v1, :cond_0

    move v0, v1

    :cond_0
    if-eqz v0, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->c(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onTouch event = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->j:Lcom/honeyspace/ui/common/touch/TouchController;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/honeyspace/ui/common/touch/TouchController;->onControllerTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    goto :goto_1

    :cond_1
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->c(Landroid/view/MotionEvent;)Z

    move-result p0

    :goto_1
    return p0
.end method

.method public final setAccessibilityUtils(Lcom/honeyspace/common/utils/AccessibilityUtils;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-void
.end method

.method public final setPreferenceDataSource(Lcom/honeyspace/sdk/source/PreferenceDataSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-void
.end method

.method public final setSaLogging(Lta/d;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->saLogging:Lta/d;

    return-void
.end method

.method public final startDrag(Ljava/util/ArrayList;FLum/a;)V
    .locals 20

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p3

    const-string v0, "dragItems"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "updateDragAndDrop"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v12, 0x0

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 v13, 0x0

    if-eqz v1, :cond_1

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_0

    :cond_1
    move-object v0, v13

    :goto_0
    const/4 v14, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getMultiSelectMode()Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v0

    if-ne v0, v14, :cond_2

    move v0, v14

    goto :goto_1

    :cond_2
    move v0, v12

    :goto_1
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v14, :cond_3

    if-nez v0, :cond_3

    move v15, v14

    goto :goto_2

    :cond_3
    move v15, v12

    :goto_2
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    sget-object v1, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;

    const/4 v2, 0x0

    const/4 v8, 0x2

    invoke-static {v1, v0, v2, v8, v13}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->getShadowPosition$default(Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;FFILjava/lang/Object;)Ljava/util/List;

    move-result-object v7

    new-instance v6, Landroid/animation/AnimatorSet;

    invoke-direct {v6}, Landroid/animation/AnimatorSet;-><init>()V

    invoke-static/range {p1 .. p1}, Lnm/m;->Q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_5
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    move v0, v12

    :goto_4
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v17, v0, 0x1

    if-ltz v0, :cond_c

    move-object v5, v1

    check-cast v5, Landroid/view/View;

    new-array v1, v8, [I

    invoke-virtual {v5, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4}, Landroid/graphics/PointF;-><init>()V

    instance-of v2, v5, Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;

    if-eqz v2, :cond_6

    move-object v2, v5

    check-cast v2, Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;

    invoke-interface {v2}, Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;->getCenterPosition()Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v3, v2}, Landroid/graphics/PointF;-><init>(Landroid/graphics/Point;)V

    goto :goto_5

    :cond_6
    new-instance v3, Landroid/graphics/PointF;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v18, 0x40000000    # 2.0f

    div-float v2, v2, v18

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v13

    int-to-float v13, v13

    div-float v13, v13, v18

    invoke-direct {v3, v2, v13}, Landroid/graphics/PointF;-><init>(FF)V

    :goto_5
    iget v2, v3, Landroid/graphics/PointF;->x:F

    iput v2, v4, Landroid/graphics/PointF;->x:F

    iget v2, v3, Landroid/graphics/PointF;->y:F

    iput v2, v4, Landroid/graphics/PointF;->y:F

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v14

    sub-int/2addr v2, v0

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v2, :cond_7

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    move-object v13, v0

    goto :goto_6

    :cond_7
    const/4 v13, 0x0

    :goto_6
    invoke-static {v5}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    move/from16 v3, p2

    invoke-virtual {v5, v3}, Landroid/view/View;->setElevation(F)V

    instance-of v0, v5, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_8

    move-object v0, v5

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_7

    :cond_8
    const/4 v0, 0x0

    :goto_7
    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->onStartDragAnimation()V

    :cond_9
    invoke-virtual {v9, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-array v0, v8, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    sget-object v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;->getDuration()J

    move-result-wide v8

    invoke-virtual {v2, v8, v9}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;->getInterpolator()Landroid/view/animation/PathInterpolator;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    aget v0, v1, v12

    int-to-float v8, v0

    aget v0, v1, v14

    int-to-float v9, v0

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    if-ne v0, v14, :cond_a

    move/from16 v19, v14

    goto :goto_8

    :cond_a
    move/from16 v19, v12

    :goto_8
    new-instance v1, Lra/c;

    move-object v0, v1

    move-object v12, v1

    move-object/from16 v1, p0

    move-object v14, v2

    move-object v2, v4

    move v3, v8

    move-object v8, v4

    move-object v4, v5

    move-object v10, v5

    move/from16 v5, v19

    move-object v11, v6

    move-object/from16 v6, p0

    move-object/from16 v19, v7

    move v7, v9

    move-object v9, v8

    const/16 v18, 0x2

    move-object v8, v13

    invoke-direct/range {v0 .. v8}, Lra/c;-><init>(Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;Landroid/graphics/PointF;FLandroid/view/View;ZLcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;FLandroid/graphics/PointF;)V

    invoke-virtual {v14, v12}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleDown;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleDown;

    invoke-virtual {v1, v10, v9, v0, v13}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->d(Landroid/view/View;Landroid/graphics/PointF;Lcom/honeyspace/ui/common/drag/DragVIProvider;Landroid/graphics/PointF;)Landroid/animation/ValueAnimator;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;

    invoke-virtual {v1, v10, v9, v2, v13}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->d(Landroid/view/View;Landroid/graphics/PointF;Lcom/honeyspace/ui/common/drag/DragVIProvider;Landroid/graphics/PointF;)Landroid/animation/ValueAnimator;

    move-result-object v2

    if-eqz v15, :cond_b

    invoke-virtual {v11, v14}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_9

    :cond_b
    invoke-virtual {v11, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v3

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getStartDelay()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Landroid/animation/AnimatorSet$Builder;->after(J)Landroid/animation/AnimatorSet$Builder;

    move-result-object v3

    invoke-virtual {v3, v14}, Landroid/animation/AnimatorSet$Builder;->after(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-virtual {v11, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/animation/AnimatorSet$Builder;->after(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :goto_9
    move-object/from16 v10, p1

    move-object v9, v1

    move-object v6, v11

    move/from16 v0, v17

    move/from16 v8, v18

    move-object/from16 v7, v19

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x1

    move-object/from16 v11, p3

    goto/16 :goto_4

    :cond_c
    invoke-static {}, Luh/a;->k0()V

    const/4 v0, 0x0

    throw v0

    :cond_d
    move-object v11, v6

    move-object v1, v9

    new-instance v0, Lr8/h;

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object v4, v11

    const/4 v5, 0x1

    invoke-direct {v0, v1, v3, v5, v2}, Lr8/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v4, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v4}, Landroid/animation/AnimatorSet;->start()V

    iput-object v4, v1, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->l:Landroid/animation/AnimatorSet;

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " - visibility:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", alpha:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
