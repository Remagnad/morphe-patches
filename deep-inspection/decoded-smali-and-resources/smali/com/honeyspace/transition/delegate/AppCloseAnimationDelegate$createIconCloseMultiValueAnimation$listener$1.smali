.class public final Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;
.super Lcom/honeyspace/transition/utils/MultiValueUpdateListener;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createIconCloseMultiValueAnimation(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;Landroid/view/View;)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $apps:[Landroid/view/RemoteAnimationTarget;

.field final synthetic $floatingView:Lcom/honeyspace/transition/floating/FloatingIconView;

.field final synthetic $homeTargetRect:Landroid/graphics/RectF;

.field final synthetic $launcherRotation:I

.field final synthetic $rotationChange:I

.field final synthetic $surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

.field final synthetic $targetRect:Landroid/graphics/RectF;

.field final synthetic $windowTargetBounds:Landroid/graphics/RectF;

.field private final cropForFiv:Landroid/graphics/Rect;

.field private cropRatioForFiv:F

.field private final croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private final currentWindowBounds:Landroid/graphics/RectF;

.field private endCrop:F

.field private final finalWindowRadius:F

.field private final floatingIconBounds:Landroid/graphics/RectF;

.field private final iMatrix:Landroid/graphics/Matrix;

.field private final iconAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private iconHeightForFiv:F

.field private final iconScaleForFiv:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private iconWidthForFiv:F

.field private final initialWindowRadius:F

.field private final isAdaptiveAnim:Z

.field private final maxScaleXForFiv:F

.field private final maxScaleYForFiv:F

.field private final maxValueForFiv:F

.field private pivotXForFiv:F

.field private pivotYForFiv:F

.field private final scaleDuration:J

.field private scaleForFiv:F

.field private final scaleInterpolator:Landroid/view/animation/Interpolator;

.field private final smallestSize:F

.field private startCrop:F

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

.field private final wMatrix:Landroid/graphics/Matrix;

.field private final windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private windowHeight:I

.field private final windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private final windowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private windowWidth:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/graphics/RectF;Landroid/view/View;Landroid/graphics/RectF;ILcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/RectF;[Landroid/view/RemoteAnimationTarget;ILcom/honeyspace/transition/utils/SurfaceTransactionApplier;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    move-object/from16 v3, p4

    iput-object v3, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$homeTargetRect:Landroid/graphics/RectF;

    move/from16 v4, p5

    iput v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$launcherRotation:I

    move-object/from16 v4, p6

    iput-object v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$floatingView:Lcom/honeyspace/transition/floating/FloatingIconView;

    move-object/from16 v4, p7

    iput-object v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$targetRect:Landroid/graphics/RectF;

    move-object/from16 v4, p8

    iput-object v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$apps:[Landroid/view/RemoteAnimationTarget;

    move/from16 v4, p9

    iput v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$rotationChange:I

    move-object/from16 v4, p10

    iput-object v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;-><init>()V

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAppAdaptiveIconAnimEnabled()Z

    move-result v4

    iput-boolean v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->isAdaptiveAnim:Z

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Float;->min(FF)F

    move-result v2

    iput v2, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->smallestSize:F

    move-object/from16 v5, p3

    invoke-static {v1, v5, v2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getStartRadius(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;F)F

    move-result v5

    iput v5, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->initialWindowRadius:F

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_RADIUS_TO()F

    move-result v6

    mul-float/2addr v6, v2

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_RADIUS_STANDARD_WIDTH()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    iput v6, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->finalWindowRadius:F

    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    iput-object v7, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->cropForFiv:Landroid/graphics/Rect;

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->width()F

    move-result v7

    div-float v7, v2, v7

    iput v7, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->maxScaleXForFiv:F

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v2, v3

    iput v2, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->maxScaleYForFiv:F

    invoke-static {v7, v2}, Ljava/lang/Float;->max(FF)F

    move-result v2

    iput v2, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->maxValueForFiv:F

    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->wMatrix:Landroid/graphics/Matrix;

    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iMatrix:Landroid/graphics/Matrix;

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->currentWindowBounds:Landroid/graphics/RectF;

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->floatingIconBounds:Landroid/graphics/RectF;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->initCropVariables()V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->setPivotXY()V

    if-eqz v4, :cond_0

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_DURATION_MS()J

    move-result-wide v7

    goto :goto_0

    :cond_0
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_SCALE_DURATION_MS()J

    move-result-wide v7

    :goto_0
    iput-wide v7, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->scaleDuration:J

    if-eqz v4, :cond_1

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v3

    goto :goto_1

    :cond_1
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v3

    :goto_1
    iput-object v3, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->scaleInterpolator:Landroid/view/animation/Interpolator;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v10

    invoke-virtual {v10}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_FROM()F

    move-result v10

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v11

    invoke-virtual {v11}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_TO()F

    move-result v11

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v12

    invoke-virtual {v12}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_START_DELAY_MS()J

    move-result-wide v12

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v14

    invoke-virtual {v14}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_DURATION_MS()J

    move-result-wide v14

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v16

    move-object/from16 p2, v9

    move-object/from16 p3, p0

    move/from16 p4, v10

    move/from16 p5, v11

    move-wide/from16 p6, v12

    move-wide/from16 p8, v14

    move-object/from16 p10, v16

    invoke-direct/range {p2 .. p10}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iconAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    const/high16 v10, 0x3f800000    # 1.0f

    const-wide/16 v11, 0x0

    move-object/from16 p2, v9

    move/from16 p4, v2

    move/from16 p5, v10

    move-wide/from16 p6, v11

    move-wide/from16 p8, v7

    move-object/from16 p10, v3

    invoke-direct/range {p2 .. p10}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iconScaleForFiv:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v2, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_WINDOW_EXIT_SCALE_FROM()F

    move-result v9

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v10

    invoke-virtual {v10}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_WINDOW_EXIT_SCALE_TO()F

    move-result v10

    move-object/from16 p2, v2

    move/from16 p4, v9

    move/from16 p5, v10

    invoke-direct/range {p2 .. p10}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v2, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    if-eqz v4, :cond_2

    new-instance v2, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget v3, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->startCrop:F

    iget v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->endCrop:F

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_START_DELAY_MS()J

    move-result-wide v7

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_DURATION_MS()J

    move-result-wide v9

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v11

    invoke-virtual {v11}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v11

    move-object/from16 p2, v2

    move-object/from16 p3, p0

    move/from16 p4, v3

    move/from16 p5, v4

    move-wide/from16 p6, v7

    move-wide/from16 p8, v9

    move-object/from16 p10, v11

    invoke-direct/range {p2 .. p10}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v2, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v2, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_START_DELAY_MS()J

    move-result-wide v3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_DURATION_MS()J

    move-result-wide v7

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v9

    move-object/from16 p2, v2

    move/from16 p4, v5

    move/from16 p5, v6

    move-wide/from16 p6, v3

    move-wide/from16 p8, v7

    move-object/from16 p10, v9

    invoke-direct/range {p2 .. p10}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v2, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v2, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM()F

    move-result v3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO()F

    move-result v4

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS()J

    move-result-wide v5

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS()J

    move-result-wide v7

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v1

    move-object/from16 p1, v2

    move-object/from16 p2, p0

    move/from16 p3, v3

    move/from16 p4, v4

    move-wide/from16 p5, v5

    move-wide/from16 p7, v7

    move-object/from16 p9, v1

    invoke-direct/range {p1 .. p9}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v2, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    goto/16 :goto_2

    :cond_2
    new-instance v2, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget v3, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->startCrop:F

    iget v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->endCrop:F

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_CROP_START_DELAY_MS()J

    move-result-wide v7

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_CROP_DURATION_MS()J

    move-result-wide v9

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v11

    invoke-virtual {v11}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_CROP_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v11

    move-object/from16 p2, v2

    move-object/from16 p3, p0

    move/from16 p4, v3

    move/from16 p5, v4

    move-wide/from16 p6, v7

    move-wide/from16 p8, v9

    move-object/from16 p10, v11

    invoke-direct/range {p2 .. p10}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v2, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v2, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_RADIUS_START_DELAY_MS()J

    move-result-wide v3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_RADIUS_DURATION_MS()J

    move-result-wide v7

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_RADIUS_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v9

    move-object/from16 p2, v2

    move/from16 p4, v5

    move/from16 p5, v6

    move-wide/from16 p6, v3

    move-wide/from16 p8, v7

    move-object/from16 p10, v9

    invoke-direct/range {p2 .. p10}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v2, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFloatingIconViewEnabled()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_ALPHA_FROM()F

    move-result v3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_ALPHA_TO()F

    move-result v4

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_ALPHA_START_DELAY_MS()J

    move-result-wide v5

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_ALPHA_DURATION_MS()J

    move-result-wide v7

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v1

    move-object/from16 p1, v2

    move-object/from16 p2, p0

    move/from16 p3, v3

    move/from16 p4, v4

    move-wide/from16 p5, v5

    move-wide/from16 p7, v7

    move-object/from16 p9, v1

    invoke-direct/range {p1 .. p9}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v2, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    goto :goto_2

    :cond_3
    new-instance v2, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_ALPHA_FROM()F

    move-result v3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_ALPHA_TO()F

    move-result v4

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WITHOUT_ICON_ALPHA_START_DELAY()J

    move-result-wide v5

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WITHOUT_ICON_ALPHA_DURATION_MS()J

    move-result-wide v7

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WITHOUT_ICON_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v1

    move-object/from16 p1, v2

    move-object/from16 p2, p0

    move/from16 p3, v3

    move/from16 p4, v4

    move-wide/from16 p5, v5

    move-wide/from16 p7, v7

    move-object/from16 p9, v1

    invoke-direct/range {p1 .. p9}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v2, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    :goto_2
    return-void
.end method

.method private final initCropVariables()V
    .locals 2

    iget v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$launcherRotation:I

    rem-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->startCrop:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->endCrop:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$homeTargetRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->cropRatioForFiv:F

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->startCrop:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->endCrop:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$homeTargetRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->cropRatioForFiv:F

    :goto_0
    return-void
.end method

.method private final setCropForTarget()V
    .locals 5

    iget v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$launcherRotation:I

    rem-int/lit8 v0, v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowWidth:I

    int-to-float v3, v3

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->cropRatioForFiv:F

    mul-float/2addr v0, v3

    float-to-int v0, v0

    move v4, v1

    move v1, v0

    move v0, v4

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowHeight:I

    int-to-float v3, v3

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->cropRatioForFiv:F

    mul-float/2addr v0, v3

    float-to-int v0, v0

    :goto_0
    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$rotationChange:I

    rem-int/lit8 v3, v3, 0x2

    if-ne v3, v2, :cond_1

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->cropForFiv:Landroid/graphics/Rect;

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowHeight:I

    add-int/2addr v3, v0

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowWidth:I

    add-int/2addr p0, v1

    invoke-virtual {v2, v0, v1, v3, p0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->cropForFiv:Landroid/graphics/Rect;

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowWidth:I

    add-int/2addr v3, v1

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowHeight:I

    add-int/2addr p0, v0

    invoke-virtual {v2, v1, v0, v3, p0}, Landroid/graphics/Rect;->set(IIII)V

    :goto_1
    return-void
.end method

.method private final setIconWidthAndHeight()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$homeTargetRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iconScaleForFiv:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v1

    mul-float/2addr v1, v0

    iput v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iconWidthForFiv:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$homeTargetRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iconScaleForFiv:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v1

    mul-float/2addr v1, v0

    iput v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iconHeightForFiv:F

    return-void
.end method

.method private final setPivotXY()V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$homeTargetRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->smallestSize:F

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->endCrop:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->cropRatioForFiv:F

    mul-float/2addr v1, v2

    mul-float/2addr v1, v0

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->endCrop:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->cropRatioForFiv:F

    mul-float/2addr v2, v3

    mul-float/2addr v2, v0

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$homeTargetRect:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v1

    const/4 v1, 0x1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    div-float/2addr v4, v1

    iput v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->pivotXForFiv:F

    iget v0, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v2

    div-float/2addr v0, v1

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->pivotYForFiv:F

    return-void
.end method

.method private final setScaleForAppWindow()V
    .locals 3

    iget v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iconWidthForFiv:F

    iget v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowWidth:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iconHeightForFiv:F

    iget v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowHeight:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Float;->max(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Float;->min(FF)F

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->scaleForFiv:F

    return-void
.end method

.method private final setViewWidthAndHeight()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->setIconWidthAndHeight()V

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->setWindowWidthAndHeight()V

    return-void
.end method

.method private final setWindowWidthAndHeight()V
    .locals 2

    iget v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$launcherRotation:I

    rem-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowWidth:I

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowHeight:I

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowWidth:I

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowHeight:I

    :goto_0
    return-void
.end method

.method private final updateFloatingIconBounds()Landroid/graphics/RectF;
    .locals 6

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iget v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$rotationChange:I

    rem-int/lit8 v1, v1, 0x2

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->floatingIconBounds:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->cropForFiv:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    iget v5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->scaleForFiv:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v2

    iput v4, v0, Landroid/graphics/RectF;->left:F

    iget v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowHeight:I

    int-to-float v2, v2

    mul-float/2addr v2, v5

    add-float/2addr v2, v4

    iput v2, v0, Landroid/graphics/RectF;->right:F

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget v2, v3, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    mul-float/2addr v2, v5

    add-float/2addr v2, v1

    iput v2, v0, Landroid/graphics/RectF;->top:F

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowWidth:I

    int-to-float p0, p0

    mul-float/2addr p0, v5

    add-float/2addr p0, v2

    iput p0, v0, Landroid/graphics/RectF;->bottom:F

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->floatingIconBounds:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->cropForFiv:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    iget v5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->scaleForFiv:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v2

    iput v4, v0, Landroid/graphics/RectF;->left:F

    iget v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowWidth:I

    int-to-float v2, v2

    mul-float/2addr v2, v5

    add-float/2addr v2, v4

    iput v2, v0, Landroid/graphics/RectF;->right:F

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget v2, v3, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    mul-float/2addr v2, v5

    add-float/2addr v2, v1

    iput v2, v0, Landroid/graphics/RectF;->top:F

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowHeight:I

    int-to-float p0, p0

    mul-float/2addr p0, v5

    add-float/2addr p0, v2

    iput p0, v0, Landroid/graphics/RectF;->bottom:F

    :goto_0
    return-object v0
.end method


# virtual methods
.method public final getCroppedSize()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getCurrentWindowBounds()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->currentWindowBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getFinalWindowRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->finalWindowRadius:F

    return p0
.end method

.method public final getFloatingIconBounds()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->floatingIconBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getIMatrix()Landroid/graphics/Matrix;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iMatrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method public final getIconAlpha()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iconAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getIconScaleForFiv()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iconScaleForFiv:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getInitialWindowRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->initialWindowRadius:F

    return p0
.end method

.method public final getMaxScaleXForFiv()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->maxScaleXForFiv:F

    return p0
.end method

.method public final getMaxScaleYForFiv()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->maxScaleYForFiv:F

    return p0
.end method

.method public final getMaxValueForFiv()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->maxValueForFiv:F

    return p0
.end method

.method public final getScaleDuration()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->scaleDuration:J

    return-wide v0
.end method

.method public final getScaleInterpolator()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->scaleInterpolator:Landroid/view/animation/Interpolator;

    return-object p0
.end method

.method public final getSmallestSize()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->smallestSize:F

    return p0
.end method

.method public final getWMatrix()Landroid/graphics/Matrix;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->wMatrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method public final getWindowAlpha()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getWindowRadius()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getWindowScale()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public onUpdate(FZ)V
    .locals 13

    iget-object p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$floatingView:Lcom/honeyspace/transition/floating/FloatingIconView;

    invoke-virtual {p2}, Lcom/honeyspace/transition/floating/FloatingIconView;->getFinalPosition()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$targetRect:Landroid/graphics/RectF;

    invoke-virtual {p2, v0}, Landroid/graphics/RectF;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$homeTargetRect:Landroid/graphics/RectF;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "set new homeTargetRect "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$homeTargetRect:Landroid/graphics/RectF;

    invoke-virtual {v0, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->setPivotXY()V

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->setViewWidthAndHeight()V

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->setCropForTarget()V

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->setScaleForAppWindow()V

    new-instance p2, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$apps:[Landroid/view/RemoteAnimationTarget;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_8

    :goto_0
    add-int/lit8 v1, v0, -0x1

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$apps:[Landroid/view/RemoteAnimationTarget;

    aget-object v0, v2, v0

    iget-object v2, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v3, "target.leash"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    iget v3, v0, Landroid/view/RemoteAnimationTarget;->mode:I

    const/4 v4, 0x1

    const/high16 v5, 0x3f800000    # 1.0f

    if-ne v3, v4, :cond_5

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFloatingIconViewEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    iget v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$rotationChange:I

    invoke-virtual {v0, v3, v4}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->transformMatrix(Landroid/graphics/RectF;I)Landroid/graphics/Matrix;

    move-result-object v0

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->currentWindowBounds:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->floatingIconBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->wMatrix:Landroid/graphics/Matrix;

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$rotationChange:I

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    rem-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_1

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    :goto_1
    new-instance v6, Landroid/graphics/RectF;

    const/4 v7, 0x0

    invoke-direct {v6, v7, v7, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->currentWindowBounds:Landroid/graphics/RectF;

    sget-object v4, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v0, v6, v3, v4}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iMatrix:Landroid/graphics/Matrix;

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->scaleForFiv:F

    iget v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->pivotXForFiv:F

    iget v6, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->pivotYForFiv:F

    invoke-virtual {v0, v3, v3, v4, v6}, Landroid/graphics/Matrix;->setScale(FFFF)V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iMatrix:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->floatingIconBounds:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    iget-object v6, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$floatingView:Lcom/honeyspace/transition/floating/FloatingIconView;

    iget-boolean v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->isAdaptiveAnim:Z

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->iconAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v5

    :goto_2
    move v7, v5

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->updateFloatingIconBounds()Landroid/graphics/RectF;

    move-result-object v8

    const v10, 0x3f19999a    # 0.6f

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v0

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->scaleForFiv:F

    mul-float v11, v0, v3

    const/4 v12, 0x0

    move v9, p1

    invoke-virtual/range {v6 .. v12}, Lcom/honeyspace/transition/floating/FloatingIconView;->update(FLandroid/graphics/RectF;FFFZ)V

    goto :goto_3

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->wMatrix:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v3}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v3

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v4}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v4

    iget v5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->pivotXForFiv:F

    iget v6, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->pivotYForFiv:F

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/graphics/Matrix;->setScale(FFFF)V

    :goto_3
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v0

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->wMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->cropForFiv:Landroid/graphics/Rect;

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setWindowCrop(Landroid/graphics/Rect;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    invoke-static {v3}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFloatingIconViewEnabled()Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v3}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v3

    goto :goto_4

    :cond_4
    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->initialWindowRadius:F

    :goto_4
    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setCornerRadius(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->floatingIconBounds:Landroid/graphics/RectF;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "window alpha : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", current rect : "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_5

    :cond_5
    iget v0, v0, Landroid/view/RemoteAnimationTarget;->mode:I

    if-nez v0, :cond_6

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v2, v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    :cond_6
    :goto_5
    if-gez v1, :cond_7

    goto :goto_6

    :cond_7
    move v0, v1

    goto/16 :goto_0

    :cond_8
    :goto_6
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;->$surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-virtual {p0, p2}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;->scheduleApply(Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    return-void
.end method
