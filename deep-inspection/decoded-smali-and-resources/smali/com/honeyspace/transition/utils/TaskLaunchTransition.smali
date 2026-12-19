.class public final Lcom/honeyspace/transition/utils/TaskLaunchTransition;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field private static final ALPHA_BOUND:F = 0.2f

.field public static final INSTANCE:Lcom/honeyspace/transition/utils/TaskLaunchTransition;

.field private static cropRect:Landroid/graphics/Rect;

.field private static finalWindowRadius:F

.field private static initialWindowRadius:F

.field private static leashAlpha:F

.field private static final matrix:Landroid/graphics/Matrix;

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/transition/utils/TaskLaunchTransition;

    invoke-direct {v0}, Lcom/honeyspace/transition/utils/TaskLaunchTransition;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->INSTANCE:Lcom/honeyspace/transition/utils/TaskLaunchTransition;

    const-string v0, "TaskLaunchTransition"

    sput-object v0, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->tag:Ljava/lang/String;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->cropRect:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->matrix:Landroid/graphics/Matrix;

    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->leashAlpha:F

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lum/c;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Lcom/honeyspace/transition/remote/RemoteAnimationTargets;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->createTaskLeashAnimator$lambda$0(Lum/c;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Lcom/honeyspace/transition/remote/RemoteAnimationTargets;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static synthetic b(Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->createTaskLeashAnimator$lambda$1(Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method private final createSurfaceParams(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;F)Lcom/honeyspace/transition/utils/SurfaceTransaction;
    .locals 8

    new-instance v0, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    invoke-virtual {p1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getUnfilteredApps()[Landroid/view/RemoteAnimationTarget;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    array-length v1, v1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-ge v2, v1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getUnfilteredApps()[Landroid/view/RemoteAnimationTarget;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v3, v3, v2

    iget-object v4, v3, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v5, "app.leash"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v4

    iget v6, v3, Landroid/view/RemoteAnimationTarget;->mode:I

    invoke-virtual {p1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getTargetMode()I

    move-result v7

    if-ne v6, v7, :cond_2

    sget v6, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->leashAlpha:F

    invoke-virtual {v4, v6}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    invoke-direct {p0, v4, p2}, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->onBuildTargetParams(Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;F)V

    iget-object v4, v3, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v4}, Landroid/app/WindowConfiguration;->getActivityType()I

    move-result v4

    const/4 v6, 0x2

    if-ne v4, v6, :cond_1

    iget-object v3, v3, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-static {v3, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v3

    const/high16 v4, -0x80000000

    invoke-virtual {v3, v4}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setLayer(I)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    goto :goto_1

    :cond_1
    iget-object v3, v3, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-static {v3, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v3

    const v4, 0x7fffffff

    invoke-virtual {v3, v4}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setLayer(I)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static synthetic createTaskLeashAnimator$default(Lcom/honeyspace/transition/utils/TaskLaunchTransition;Landroid/view/View;Lum/c;FLcom/honeyspace/transition/remote/RemoteAnimationTargets;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;ZILandroid/graphics/RectF;ILjava/lang/Object;)Landroid/animation/Animator;
    .locals 15

    move/from16 v0, p13

    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    move v12, v1

    goto :goto_0

    :cond_0
    move/from16 v12, p10

    :goto_0
    and-int/lit16 v1, v0, 0x400

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    move v13, v1

    goto :goto_1

    :cond_1
    move/from16 v13, p11

    :goto_1
    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_2

    move-object/from16 v14, p7

    goto :goto_2

    :cond_2
    move-object/from16 v14, p12

    :goto_2
    move-object v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    invoke-virtual/range {v2 .. v14}, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->createTaskLeashAnimator(Landroid/view/View;Lum/c;FLcom/honeyspace/transition/remote/RemoteAnimationTargets;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;ZILandroid/graphics/RectF;)Landroid/animation/Animator;

    move-result-object v0

    return-object v0
.end method

.method private static final createTaskLeashAnimator$lambda$0(Lum/c;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Lcom/honeyspace/transition/remote/RemoteAnimationTargets;Landroid/animation/ValueAnimator;)V
    .locals 3

    const-string v0, "$progressCallback"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$sceneBound"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$startBound"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$clipInsets"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$localBound"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$applier"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$targets"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/samsung/android/util/InterpolatorUtils;->SINE_IN_OUT_80:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p7, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {p7}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {p0, v2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-virtual {p0, v0, p1, p2}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FLandroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p1

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {p0, v0, p3, p2}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FLandroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    invoke-static {p4, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRect(Landroid/graphics/RectF;)Landroid/graphics/Rect;

    move-result-object p0

    sput-object p0, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->cropRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result p0

    if-gez p0, :cond_0

    return-void

    :cond_0
    sget-object p0, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->matrix:Landroid/graphics/Matrix;

    sget-object p2, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->cropRect:Landroid/graphics/Rect;

    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3, p2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    sget-object p2, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p0, p3, p1, p2}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    sget-object p0, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->INSTANCE:Lcom/honeyspace/transition/utils/TaskLaunchTransition;

    invoke-virtual {p7}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-direct {p0, p6, p1}, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->createSurfaceParams(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;F)Lcom/honeyspace/transition/utils/SurfaceTransaction;

    move-result-object p0

    invoke-virtual {p5, p0}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;->scheduleApply(Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    return-void
.end method

.method private static final createTaskLeashAnimator$lambda$1(Landroid/animation/ValueAnimator;)V
    .locals 1

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    sput p0, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->leashAlpha:F

    return-void
.end method

.method private final onBuildTargetParams(Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;F)V
    .locals 2

    sget-object p0, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, p0}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->cropRect:Landroid/graphics/Rect;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setWindowCrop(Landroid/graphics/Rect;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    sget v0, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->initialWindowRadius:F

    sget v1, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->finalWindowRadius:F

    invoke-virtual {p1, p2, v0, v1}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->mapRange(FFF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setCornerRadius(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    return-void
.end method


# virtual methods
.method public final createTaskLeashAnimator(Landroid/view/View;Lum/c;FLcom/honeyspace/transition/remote/RemoteAnimationTargets;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;ZILandroid/graphics/RectF;)Landroid/animation/Animator;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lum/c;",
            "F",
            "Lcom/honeyspace/transition/remote/RemoteAnimationTargets;",
            "Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            "ZI",
            "Landroid/graphics/RectF;",
            ")",
            "Landroid/animation/Animator;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v9, p2

    move/from16 v1, p3

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    move-object/from16 v6, p8

    move-object/from16 v5, p9

    move/from16 v10, p10

    move/from16 v2, p11

    move-object/from16 v7, p12

    const-string v8, "targetView"

    invoke-static {v0, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "progressCallback"

    invoke-static {v9, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "targets"

    move-object/from16 v11, p4

    invoke-static {v11, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "applier"

    move-object/from16 v12, p5

    invoke-static {v12, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "sceneBound"

    invoke-static {v3, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "startBound"

    invoke-static {v4, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "localBound"

    invoke-static {v6, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "clipInsets"

    invoke-static {v5, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "windowTargetBounds"

    invoke-static {v7, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    sput v1, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->initialWindowRadius:F

    invoke-static {v8}, Lcom/android/systemui/shared/system/QuickStepContract;->getWindowCornerRadius(Landroid/content/Context;)F

    move-result v13

    sput v13, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->finalWindowRadius:F

    const-string v13, "context"

    invoke-static {v8, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isLargeDisplay(Landroid/content/Context;)Z

    move-result v8

    if-nez v8, :cond_0

    if-eqz v2, :cond_0

    sget-object v8, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    invoke-virtual {v8, v7, v2}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->transformMatrix(Landroid/graphics/RectF;I)Landroid/graphics/Matrix;

    move-result-object v13

    invoke-virtual {v13, v3}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    invoke-virtual {v8, v7, v2}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->transformMatrix(Landroid/graphics/RectF;I)Landroid/graphics/Matrix;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    :cond_0
    sget v7, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->finalWindowRadius:F

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v13, "isRealSnapshot: "

    invoke-direct {v8, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v13, ", initWindowRadius: "

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", finalWindowRadius: "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", rotationDelta: "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sceneBound: "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", startBound: "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", localBound: "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", clipInsets: "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, p0

    invoke-static {v2, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v13, 0x2

    new-array v1, v13, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v14

    new-instance v15, Lcom/honeyspace/transition/utils/d;

    move-object v1, v15

    move-object/from16 v2, p2

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    move-object/from16 v5, p9

    move-object/from16 v6, p8

    move-object/from16 v7, p5

    move-object/from16 v8, p4

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/transition/utils/d;-><init>(Lum/c;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)V

    invoke-virtual {v14, v15}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v1, Lcom/honeyspace/transition/utils/TaskLaunchTransition$createTaskLeashAnimator$2;

    invoke-direct {v1, v9}, Lcom/honeyspace/transition/utils/TaskLaunchTransition$createTaskLeashAnimator$2;-><init>(Lum/c;)V

    invoke-virtual {v14, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    invoke-virtual {v1, v14}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    sget-object v2, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v3, v13, [F

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    aput v5, v3, v4

    const/4 v6, 0x0

    if-eqz v10, :cond_1

    move v7, v6

    goto :goto_0

    :cond_1
    move v7, v5

    :goto_0
    const/4 v8, 0x1

    aput v7, v3, v8

    invoke-static {v0, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/transition/anim/Interpolators;->INSTANCE:Lcom/honeyspace/transition/anim/Interpolators;

    sget-object v3, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v7

    const v9, 0x3e4ccccd    # 0.2f

    invoke-virtual {v2, v7, v9, v5}, Lcom/honeyspace/transition/anim/Interpolators;->clampToProgress(Landroid/view/animation/Interpolator;FF)Landroid/view/animation/Interpolator;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v1, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    new-array v0, v13, [F

    aput v6, v0, v4

    if-eqz v10, :cond_2

    goto :goto_1

    :cond_2
    move v5, v6

    :goto_1
    aput v5, v0, v8

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v3

    invoke-virtual {v2, v3, v6, v9}, Lcom/honeyspace/transition/anim/Interpolators;->clampToProgress(Landroid/view/animation/Interpolator;FF)Landroid/view/animation/Interpolator;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v2, Lm6/j;

    invoke-direct {v2, v13}, Lm6/j;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v1, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    return-object v1

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->tag:Ljava/lang/String;

    return-object p0
.end method
