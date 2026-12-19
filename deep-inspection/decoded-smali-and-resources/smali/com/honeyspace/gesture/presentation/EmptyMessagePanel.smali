.class public final Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/presentation/GestureViewInterface;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$Companion;

.field private static final EMPTY_PANEL_DISAPPEAR_DURATION_MS:J = 0x12cL


# instance fields
.field private final dimColor:I

.field private final dimFactor:I

.field private final displaySize:Landroid/graphics/Point;

.field private downPosX:F

.field private emptyMessagePanelFadeProgress:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final emptyMessageTextView:Landroid/view/View;

.field private homeFadeProgress:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;

.field private final taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->Companion:Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;Landroid/graphics/Point;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const-string v3, "context"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "taskViewMoveListener"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "displaySize"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    iput-object v2, v0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->displaySize:Landroid/graphics/Point;

    const-string v1, "EmptyMessagePanel"

    iput-object v1, v0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->tag:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0603ab

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    iput v1, v0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->dimColor:I

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b002e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->dimFactor:I

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->homeFadeProgress:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->emptyMessagePanelFadeProgress:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static/range {p1 .. p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, La9/a;->e:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v2

    const v4, 0x7f0d0073

    const/4 v5, 0x0

    invoke-static {v1, v4, v0, v5, v2}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    check-cast v1, La9/a;

    const-string v2, "inflate(inflater, this, false)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v2

    const-string v4, "emptyMessageLayoutBinding.root"

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->emptyMessageTextView:Landroid/view/View;

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$1;

    invoke-direct {v7, v0, v3}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$1;-><init>(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$2;

    invoke-direct {v13, v0, v3}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$2;-><init>(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic a(F)F
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->getDisappearingEmptyMessagePanelWithAnimation$lambda$5$lambda$1(F)F

    move-result p0

    return p0
.end method

.method public static final synthetic access$getDimColor$p(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->dimColor:I

    return p0
.end method

.method public static final synthetic access$getDimFactor$p(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->dimFactor:I

    return p0
.end method

.method public static final synthetic access$getEmptyMessagePanelFadeProgress$p(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->emptyMessagePanelFadeProgress:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$getEmptyMessageTextView$p(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->emptyMessageTextView:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getHomeFadeProgress$p(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->homeFadeProgress:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$getTaskViewMoveListener$p(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;)Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    return-object p0
.end method

.method public static synthetic b(FLcom/honeyspace/gesture/presentation/EmptyMessagePanel;ZLandroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->getDisappearingEmptyMessagePanelWithAnimation$lambda$5$lambda$2(FLcom/honeyspace/gesture/presentation/EmptyMessagePanel;ZLandroid/animation/ValueAnimator;)V

    return-void
.end method

.method private final getDisappearingEmptyMessagePanelWithAnimation(Z)Landroid/animation/ValueAnimator;
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->gotoHome()V

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->homeFadeProgress:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    const-wide/16 v3, 0x12c

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v3, Lr8/a;

    invoke-direct {v3, v1}, Lr8/a;-><init>(I)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v1, Lcom/honeyspace/gesture/presentation/a;

    invoke-direct {v1, v0, p0, p1}, Lcom/honeyspace/gesture/presentation/a;-><init>(FLcom/honeyspace/gesture/presentation/EmptyMessagePanel;Z)V

    invoke-virtual {v2, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance p1, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$lambda$5$$inlined$doOnEnd$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$lambda$5$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;)V

    invoke-virtual {v2, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v2

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static synthetic getDisappearingEmptyMessagePanelWithAnimation$default(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;ZILjava/lang/Object;)Landroid/animation/ValueAnimator;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->getDisappearingEmptyMessagePanelWithAnimation(Z)Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0
.end method

.method private static final getDisappearingEmptyMessagePanelWithAnimation$lambda$5$lambda$1(F)F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p0, v0

    mul-float v0, p0, p0

    mul-float/2addr v0, p0

    const/4 p0, 0x1

    int-to-float p0, p0

    add-float/2addr v0, p0

    return v0
.end method

.method private static final getDisappearingEmptyMessagePanelWithAnimation$lambda$5$lambda$2(FLcom/honeyspace/gesture/presentation/EmptyMessagePanel;ZLandroid/animation/ValueAnimator;)V
    .locals 11

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p3

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p3, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result v4

    mul-float p3, p0, v4

    sub-float p3, p0, p3

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$1;

    const/4 v6, 0x0

    move-object v0, v10

    move-object v1, p1

    move v2, p2

    move v3, p0

    move v5, p3

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$1;-><init>(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;ZFFFLkotlin/coroutines/Continuation;)V

    const/4 p0, 0x3

    const/4 p2, 0x0

    move-object v5, v7

    move-object v6, v8

    move-object v7, v9

    move-object v8, v10

    move v9, p0

    move-object v10, p2

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$2;

    const/4 p0, 0x0

    invoke-direct {v3, p1, p3, p0}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$2;-><init>(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;FLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public addViewList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;)V"
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureViewInterface$DefaultImpls;->addViewList(Lcom/honeyspace/gesture/presentation/GestureViewInterface;Ljava/util/List;)V

    return-void
.end method

.method public animateToRecentViewPositions(Lcom/honeyspace/sdk/source/entity/TaskViewInfo;)V
    .locals 2

    const-string v0, "taskViewInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->getDisappearingEmptyMessagePanelWithAnimation(Z)Landroid/animation/ValueAnimator;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getRecentEnterAnimation()Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->getRecentEnterAnimator()Landroid/animation/Animator;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method public clear()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/GestureViewInterface$DefaultImpls;->clear(Lcom/honeyspace/gesture/presentation/GestureViewInterface;)V

    return-void
.end method

.method public disappearTaskListWithAnimation()V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->getDisappearingEmptyMessagePanelWithAnimation$default(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;ZILjava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public final getColorAlphaBound(II)I
    .locals 0

    const p0, 0xffffff

    and-int/2addr p0, p1

    const/16 p1, 0xff

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getTargetTaskRecyclerViewPosition()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/GestureViewInterface$DefaultImpls;->getTargetTaskRecyclerViewPosition(Lcom/honeyspace/gesture/presentation/GestureViewInterface;)I

    move-result p0

    return p0
.end method

.method public isCreatedFromHome()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/GestureViewInterface$DefaultImpls;->isCreatedFromHome(Lcom/honeyspace/gesture/presentation/GestureViewInterface;)Z

    move-result p0

    return p0
.end method

.method public isTaskListAppeared()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/GestureViewInterface$DefaultImpls;->isTaskListAppeared(Lcom/honeyspace/gesture/presentation/GestureViewInterface;)Z

    move-result p0

    return p0
.end method

.method public move(Landroid/view/MotionEvent;Landroid/graphics/Rect;Z)V
    .locals 6

    const-string p3, "motionEvent"

    invoke-static {p1, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "topDrawnRect"

    invoke-static {p2, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget p2, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->downPosX:F

    sub-float/2addr p1, p2

    const/4 p2, 0x0

    cmpg-float p3, p1, p2

    if-gez p3, :cond_0

    move p1, p2

    :cond_0
    iget-object p2, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->displaySize:Landroid/graphics/Point;

    iget p2, p2, Landroid/graphics/Point;->x:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p1, p2

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p3, p1, p2

    if-lez p3, :cond_1

    move p1, p2

    :cond_1
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$move$1;

    const/4 p2, 0x0

    invoke-direct {v3, p0, p1, p2}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$move$1;-><init>(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;FLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onActionDownEvent(Landroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "motionEvent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->downPosX:F

    return-void
.end method

.method public onStartQuickSwitchLaunchTask(FLandroid/view/MotionEvent;)V
    .locals 1

    const-string p1, "motionEvent"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    const/4 p2, 0x0

    const/4 v0, 0x0

    invoke-static {p0, v0, p1, p2}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->getDisappearingEmptyMessagePanelWithAnimation$default(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;ZILjava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public onStartQuickSwitchWithThreeFinger(Z)V
    .locals 0

    return-void
.end method

.method public requestAppearTaskList(ZLandroid/view/MotionEvent;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureViewInterface$DefaultImpls;->requestAppearTaskList(Lcom/honeyspace/gesture/presentation/GestureViewInterface;ZLandroid/view/MotionEvent;)V

    return-void
.end method
