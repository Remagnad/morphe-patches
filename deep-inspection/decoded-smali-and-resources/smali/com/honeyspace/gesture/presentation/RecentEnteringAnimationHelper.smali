.class public final Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper$Companion;

.field private static final GESTURE_TO_RECENT_ANIMATION_DURATION_MS:J = 0x12cL

.field private static final TRANSLATION_START_DELAY_MS:J = 0xaL


# instance fields
.field private final animateTargetViewList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final displaySize:Landroid/graphics/Point;

.field private final hideLeash:Z

.field private final leashUpdateCallback:Lum/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/g;"
        }
    .end annotation
.end field

.field private final parentView:Landroid/view/ViewGroup;

.field private final scrollInterpolator:Landroid/view/animation/Interpolator;

.field private final tag:Ljava/lang/String;

.field private final taskViewInfo:Lcom/honeyspace/sdk/source/entity/TaskViewInfo;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->Companion:Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/source/entity/TaskViewInfo;Landroid/graphics/Point;Ljava/util/List;ZLum/g;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Lcom/honeyspace/sdk/source/entity/TaskViewInfo;",
            "Landroid/graphics/Point;",
            "Ljava/util/List<",
            "+",
            "Landroid/view/View;",
            ">;Z",
            "Lum/g;",
            ")V"
        }
    .end annotation

    const-string v0, "parentView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskViewInfo"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displaySize"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "animateTargetViewList"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "leashUpdateCallback"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->parentView:Landroid/view/ViewGroup;

    iput-object p2, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->taskViewInfo:Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    iput-object p3, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->displaySize:Landroid/graphics/Point;

    iput-object p4, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->animateTargetViewList:Ljava/util/List;

    iput-boolean p5, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->hideLeash:Z

    iput-object p6, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->leashUpdateCallback:Lum/g;

    const-string p1, "RecentEnteringAnimationHelper"

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->tag:Ljava/lang/String;

    new-instance p1, Lr8/a;

    const/4 p2, 0x4

    invoke-direct {p1, p2}, Lr8/a;-><init>(I)V

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->scrollInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public static synthetic a(F)F
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->scrollInterpolator$lambda$0(F)F

    move-result p0

    return p0
.end method

.method public static final synthetic access$getHideLeash$p(Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->hideLeash:Z

    return p0
.end method

.method public static final synthetic access$getLeashUpdateCallback$p(Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;)Lum/g;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->leashUpdateCallback:Lum/g;

    return-object p0
.end method

.method private static final animateToRecent$lambda$7$lambda$4$lambda$3(Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;Landroid/animation/ValueAnimator;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->updateCurrentLeashTaskView(F)V

    return-void
.end method

.method private static final animateToRecent$lambda$7$lambda$6$lambda$5(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;Landroid/animation/ValueAnimator;)V
    .locals 0

    const-string p1, "$targetView"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public static synthetic b(Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->animateToRecent$lambda$7$lambda$4$lambda$3(Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static synthetic c(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->animateToRecent$lambda$7$lambda$6$lambda$5(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method private final getPivot(Landroid/graphics/Rect;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 3

    new-instance p0, Landroid/graphics/PointF;

    iget v0, p1, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iget v2, p2, Landroid/graphics/PointF;->x:F

    mul-float/2addr v1, v2

    add-float/2addr v1, v0

    iget v0, p1, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    iget p2, p2, Landroid/graphics/PointF;->y:F

    mul-float/2addr p1, p2

    add-float/2addr p1, v0

    invoke-direct {p0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p0
.end method

.method private final getPivotRatio(Landroid/view/View;)Landroid/graphics/PointF;
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/View;->getPivotX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/View;->getPivotY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v1, p1

    invoke-direct {p0, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p0

    :cond_1
    :goto_0
    new-instance p0, Landroid/graphics/PointF;

    const/high16 p1, 0x3f000000    # 0.5f

    invoke-direct {p0, p1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p0
.end method

.method private final getViewFromRects(Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/view/View;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_0

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-direct {p0, v1}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->getViewRect(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private final getViewRect(Landroid/view/View;)Landroid/graphics/Rect;
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->parentView:Landroid/view/ViewGroup;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result p0

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result v2

    mul-float/2addr v2, v1

    mul-float/2addr v2, p0

    float-to-int v1, v2

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p1

    mul-float/2addr p1, v2

    mul-float/2addr p1, p0

    float-to-int p0, p1

    new-instance p1, Landroid/graphics/Rect;

    const/4 v2, 0x0

    aget v2, v0, v2

    const/4 v3, 0x1

    aget v0, v0, v3

    add-int/2addr v1, v2

    add-int/2addr p0, v0

    invoke-direct {p1, v2, v0, v1, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p1
.end method

.method private static final scrollInterpolator$lambda$0(F)F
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

.method private final updateCurrentLeashTaskView(F)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->leashUpdateCallback:Lum/g;

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->parentView:Landroid/view/ViewGroup;

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->parentView:Landroid/view/ViewGroup;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, p0, p1, v2}, Lum/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final animateToRecent(Lum/a;)V
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "endCallback"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    iget-object v3, v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->parentView:Landroid/view/ViewGroup;

    invoke-static {v3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v3

    iget-object v4, v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->animateTargetViewList:Ljava/util/List;

    invoke-direct {v0, v4}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->getViewFromRects(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    iget-object v5, v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->displaySize:Landroid/graphics/Point;

    iget v6, v5, Landroid/graphics/Point;->x:I

    int-to-float v6, v6

    mul-float/2addr v6, v3

    iget v5, v5, Landroid/graphics/Point;->y:I

    int-to-float v5, v5

    mul-float/2addr v5, v3

    iget-object v7, v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->animateTargetViewList:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    if-ge v9, v7, :cond_6

    iget-object v11, v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->animateTargetViewList:Ljava/util/List;

    invoke-interface {v11, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/view/View;

    if-nez v11, :cond_0

    move-object v1, v2

    move-object/from16 v20, v4

    move/from16 v19, v7

    const/4 v7, 0x0

    goto/16 :goto_6

    :cond_0
    check-cast v11, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {v11}, Landroid/view/View;->getVisibility()I

    move-result v12

    const/4 v13, 0x4

    if-ne v12, v13, :cond_1

    const/4 v12, 0x1

    goto :goto_1

    :cond_1
    const/4 v12, 0x0

    :goto_1
    if-eqz v12, :cond_2

    const-wide/16 v15, 0x0

    goto :goto_2

    :cond_2
    const-wide/16 v15, 0xa

    :goto_2
    move-wide/from16 v17, v15

    iget-object v13, v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->taskViewInfo:Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getViewRectList()Ljava/util/List;

    move-result-object v13

    new-instance v15, Landroid/animation/AnimatorSet;

    invoke-direct {v15}, Landroid/animation/AnimatorSet;-><init>()V

    invoke-direct {v0, v11}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->getPivotRatio(Landroid/view/View;)Landroid/graphics/PointF;

    move-result-object v8

    invoke-interface {v13, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v14, v19

    check-cast v14, Landroid/graphics/Rect;

    invoke-direct {v0, v14, v8}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->getPivot(Landroid/graphics/Rect;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v14

    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v20, v4

    move-object/from16 v4, v19

    check-cast v4, Landroid/graphics/Rect;

    invoke-direct {v0, v4, v8}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->getPivot(Landroid/graphics/Rect;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v4

    sget-object v8, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    move/from16 v19, v7

    const/4 v7, 0x1

    new-array v1, v7, [F

    iget v7, v14, Landroid/graphics/PointF;->x:F

    move/from16 v21, v10

    iget v10, v4, Landroid/graphics/PointF;->x:F

    sub-float/2addr v7, v10

    div-float/2addr v7, v3

    invoke-virtual {v11}, Landroid/view/View;->getTranslationX()F

    move-result v10

    add-float/2addr v10, v7

    const/4 v7, 0x0

    aput v10, v1, v7

    invoke-static {v11, v8, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    move-wide/from16 v7, v17

    invoke-virtual {v1, v7, v8}, Landroid/animation/Animator;->setStartDelay(J)V

    invoke-virtual {v15, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    sget-object v1, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    move-object/from16 v17, v2

    const/4 v10, 0x1

    new-array v2, v10, [F

    iget v14, v14, Landroid/graphics/PointF;->y:F

    iget v4, v4, Landroid/graphics/PointF;->y:F

    sub-float/2addr v14, v4

    div-float/2addr v14, v3

    const/4 v4, 0x0

    aput v14, v2, v4

    invoke-static {v11, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {v1, v7, v8}, Landroid/animation/Animator;->setStartDelay(J)V

    invoke-virtual {v15, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    sget-object v1, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    new-array v2, v10, [F

    invoke-interface {v13, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v6

    aput v7, v2, v4

    invoke-static {v11, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    sget-object v1, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    new-array v2, v10, [F

    invoke-interface {v13, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v5

    aput v7, v2, v4

    invoke-static {v11, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v2, v10, [F

    iget-object v7, v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->taskViewInfo:Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getViewAlphaList()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    aput v7, v2, v4

    invoke-static {v11, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getColorFilter()F

    move-result v1

    iget-object v2, v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->taskViewInfo:Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getSceneColorFilter()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    cmpg-float v1, v1, v2

    if-nez v1, :cond_3

    const/4 v1, 0x1

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    :goto_3
    if-nez v1, :cond_4

    sget-object v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->Companion:Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion;->getCOLOR_FILTER()Landroid/util/Property;

    move-result-object v1

    const/4 v2, 0x1

    new-array v4, v2, [F

    iget-object v2, v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->taskViewInfo:Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getSceneColorFilter()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    const/4 v7, 0x0

    aput v2, v4, v7

    invoke-static {v11, v1, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_4

    :cond_4
    const/4 v7, 0x0

    :goto_4
    const/4 v1, 0x2

    if-eqz v12, :cond_5

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    new-instance v2, La7/g;

    const/4 v4, 0x1

    invoke-direct {v2, v4, v0}, La7/g;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v15, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move v10, v4

    goto :goto_5

    :cond_5
    new-array v2, v1, [F

    fill-array-data v2, :array_1

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    new-instance v4, La7/g;

    invoke-direct {v4, v1, v11}, La7/g;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v15, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move/from16 v10, v21

    :goto_5
    iget-object v1, v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->scrollInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v15, v1}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    move-object/from16 v1, v17

    invoke-virtual {v1, v15}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :goto_6
    add-int/lit8 v9, v9, 0x1

    move-object v2, v1

    move/from16 v7, v19

    move-object/from16 v4, v20

    move-object/from16 v1, p1

    goto/16 :goto_0

    :cond_6
    move-object v1, v2

    move/from16 v21, v10

    iget-object v2, v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->taskViewInfo:Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getRecentEnterAnimation()Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->getRecentEnterAnimator()Landroid/animation/Animator;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->taskViewInfo:Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getRecentEnterAnimation()Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->getRecentEnterAnimationEndListener()Landroid/animation/Animator$AnimatorListener;

    move-result-object v3

    if-eqz v21, :cond_7

    invoke-virtual {v2, v3}, Landroid/animation/Animator;->removeListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v1, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :cond_7
    new-instance v3, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper$animateToRecent$lambda$10$$inlined$doOnStart$1;

    invoke-direct {v3, v0}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper$animateToRecent$lambda$10$$inlined$doOnStart$1;-><init>(Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;)V

    invoke-virtual {v1, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper$animateToRecent$lambda$10$$inlined$doOnEnd$1;

    move-object/from16 v3, p1

    invoke-direct {v0, v3}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper$animateToRecent$lambda$10$$inlined$doOnEnd$1;-><init>(Lum/a;)V

    invoke-virtual {v1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    const-wide/16 v3, 0x12c

    invoke-virtual {v1, v3, v4}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    invoke-virtual {v1, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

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

.method public final finishEnteringRecentsImmediate()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->taskViewInfo:Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getTaskIdList()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "finishEnteringRecentsImmediate, taskViewList : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->taskViewInfo:Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getRecentEnterAnimation()Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->getRecentEnterAnimator()Landroid/animation/Animator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/Animator;->start()V

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->tag:Ljava/lang/String;

    return-object p0
.end method
