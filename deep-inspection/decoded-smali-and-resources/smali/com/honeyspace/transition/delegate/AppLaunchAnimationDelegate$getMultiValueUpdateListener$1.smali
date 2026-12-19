.class public final Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;
.super Lcom/honeyspace/transition/utils/MultiValueUpdateListener;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->getMultiValueUpdateListener([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Landroid/graphics/Rect;Landroid/graphics/RectF;Lcom/honeyspace/transition/floating/FloatingIconView;Z)Lcom/honeyspace/transition/utils/MultiValueUpdateListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $appTargets:[Landroid/view/RemoteAnimationTarget;

.field final synthetic $finalWindowRadius:F

.field final synthetic $floatingView:Lcom/honeyspace/transition/floating/FloatingIconView;

.field final synthetic $initialWindowRadius:F

.field final synthetic $isTranslucent:Z

.field final synthetic $launcherIconBounds:Landroid/graphics/RectF;

.field final synthetic $smallestSize:F

.field final synthetic $surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

.field final synthetic $wallpapers:[Landroid/view/RemoteAnimationTarget;

.field final synthetic $windowTargetBounds:Landroid/graphics/Rect;

.field private cancelWithoutFiv:Z

.field private cancelledRadius:F

.field private final crop:Landroid/graphics/Rect;

.field private croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private endCrop:F

.field private final floatingIconBounds:Landroid/graphics/RectF;

.field private iconAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private iconHeight:F

.field private iconScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private iconWidth:F

.field private final isAdaptiveAnim:Z

.field private isCancelAnim:Z

.field private isLandscape:Z

.field private mCropRatio:F

.field private final matrix:Landroid/graphics/Matrix;

.field public otherWindowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private pivotX:F

.field private pivotY:F

.field private scale:F

.field private final scaleDuration:J

.field private scaleInterpolator:Landroid/view/animation/Interpolator;

.field private startCrop:F

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

.field private wallpaperScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private windowHeight:I

.field private windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private windowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private windowWidth:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Lcom/honeyspace/transition/floating/FloatingIconView;FFFLandroid/graphics/Rect;Landroid/graphics/RectF;F[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Z[Landroid/view/RemoteAnimationTarget;)V
    .locals 17

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    iput-object v10, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    move-object/from16 v0, p2

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$floatingView:Lcom/honeyspace/transition/floating/FloatingIconView;

    move/from16 v11, p4

    iput v11, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$initialWindowRadius:F

    move/from16 v12, p5

    iput v12, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$finalWindowRadius:F

    move-object/from16 v1, p6

    iput-object v1, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    move-object/from16 v1, p7

    iput-object v1, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$launcherIconBounds:Landroid/graphics/RectF;

    move/from16 v1, p8

    iput v1, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$smallestSize:F

    move-object/from16 v1, p9

    iput-object v1, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$appTargets:[Landroid/view/RemoteAnimationTarget;

    move-object/from16 v1, p10

    iput-object v1, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    move/from16 v1, p11

    iput-boolean v1, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$isTranslucent:Z

    move-object/from16 v1, p12

    iput-object v1, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$wallpapers:[Landroid/view/RemoteAnimationTarget;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;-><init>()V

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAppAdaptiveIconAnimEnabled()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/transition/floating/FloatingIconView;->isAdaptiveAnim()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/transition/floating/FloatingIconView;->isFakeAdaptiveAnimAllowed()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    move v13, v2

    goto :goto_0

    :cond_1
    move v13, v3

    :goto_0
    iput-boolean v13, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->isAdaptiveAnim:Z

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->crop:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->matrix:Landroid/graphics/Matrix;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->floatingIconBounds:Landroid/graphics/RectF;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTarget$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    iput-boolean v2, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->isLandscape:Z

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->initCropVariables()V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->setPivotXY()V

    if-eqz v13, :cond_3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_DURATION_MS()J

    move-result-wide v0

    goto :goto_2

    :cond_3
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS()J

    move-result-wide v0

    :goto_2
    move-wide v14, v0

    iput-wide v14, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scaleDuration:J

    if-eqz v13, :cond_4

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v0

    goto :goto_3

    :cond_4
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v0

    :goto_3
    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scaleInterpolator:Landroid/view/animation/Interpolator;

    new-instance v8, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_HOME_EXIT_ICON_ALPHA_FROM()F

    move-result v2

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_HOME_EXIT_ICON_ALPHA_TO()F

    move-result v3

    const-wide/16 v4, 0x0

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_HOME_EXIT_ICON_ALPHA_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_HOME_EXIT_ICON_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v16

    move-object v0, v8

    move-object/from16 v1, p0

    move-object v10, v8

    move-object/from16 v8, v16

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v10, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v10, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    const/high16 v2, 0x3f800000    # 1.0f

    iget-object v8, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scaleInterpolator:Landroid/view/animation/Interpolator;

    move-object v0, v10

    move/from16 v3, p3

    move-wide v6, v14

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v10, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v10, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_WINDOW_ENTER_SCALE_FROM()F

    move-result v2

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_WINDOW_ENTER_SCALE_TO()F

    move-result v3

    iget-object v8, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scaleInterpolator:Landroid/view/animation/Interpolator;

    move-object v0, v10

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v10, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v10, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_WALLPAPER_EXIT_SCALE_FROM()F

    move-result v2

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_WALLPAPER_EXIT_SCALE_TO()F

    move-result v3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_WALLPAPER_EXIT_SCALE_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_WALLPAPER_EXIT_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v10

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v10, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->wallpaperScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    if-eqz v13, :cond_5

    new-instance v10, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget v2, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->startCrop:F

    iget v3, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->endCrop:F

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_START_DELAY_MS()J

    move-result-wide v4

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v10

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v10, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v10, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_START_DELAY_MS()J

    move-result-wide v4

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v10

    move/from16 v2, p4

    move/from16 v3, p5

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v10, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM()F

    move-result v1

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO()F

    move-result v2

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS()J

    move-result-wide v3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS()J

    move-result-wide v5

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v7

    move-object/from16 p1, v0

    move-object/from16 p2, p0

    move/from16 p3, v1

    move/from16 p4, v2

    move-wide/from16 p5, v3

    move-wide/from16 p7, v5

    move-object/from16 p9, v7

    invoke-direct/range {p1 .. p9}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    goto/16 :goto_4

    :cond_5
    new-instance v10, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget v2, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->startCrop:F

    iget v3, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->endCrop:F

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_CROP_START_DELAY_MS()J

    move-result-wide v4

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_CROP_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_CROP_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v10

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v10, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v10, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_RADIUS_START_DELAY_MS()J

    move-result-wide v4

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_RADIUS_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_RADIUS_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v10

    move/from16 v2, p4

    move/from16 v3, p5

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v10, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_ALPHA_FROM()F

    move-result v1

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_ALPHA_TO()F

    move-result v2

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_ALPHA_START_DELAY_MS()J

    move-result-wide v3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_ALPHA_DURATION_MS()J

    move-result-wide v5

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v7

    move-object/from16 p1, v0

    move-object/from16 p2, p0

    move/from16 p3, v1

    move/from16 p4, v2

    move-wide/from16 p5, v3

    move-wide/from16 p7, v5

    move-object/from16 p9, v7

    invoke-direct/range {p1 .. p9}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    :goto_4
    return-void

    :cond_6
    const-string v0, "target"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method private final getFloatingIconAlpha(Z)F
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->cancelWithoutFiv:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$isTranslucent:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->isAdaptiveAnim:Z

    if-eqz v0, :cond_1

    if-nez p1, :cond_1

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result p0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private final initCancelCropVariables()V
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->isLandscape:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->startCrop:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->endCrop:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$launcherIconBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->mCropRatio:F

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->startCrop:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->endCrop:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$launcherIconBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->mCropRatio:F

    :goto_0
    return-void
.end method

.method private final initCropVariables()V
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->isLandscape:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->startCrop:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->endCrop:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$launcherIconBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->mCropRatio:F

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->startCrop:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->endCrop:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$launcherIconBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->mCropRatio:F

    :goto_0
    return-void
.end method

.method private final setCropForTarget()V
    .locals 5

    iget-boolean v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->isLandscape:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget v2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowWidth:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    iget v2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->mCropRatio:F

    mul-float/2addr v0, v2

    float-to-int v0, v0

    move v4, v1

    move v1, v0

    move v0, v4

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    iget v2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowHeight:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    iget v2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->mCropRatio:F

    mul-float/2addr v0, v2

    float-to-int v0, v0

    :goto_0
    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->crop:Landroid/graphics/Rect;

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowWidth:I

    add-int/2addr v3, v1

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowHeight:I

    add-int/2addr p0, v0

    invoke-virtual {v2, v1, v0, v3, p0}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private final setIconWidthAndHeight()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$launcherIconBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v1

    mul-float/2addr v1, v0

    iput v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconWidth:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$launcherIconBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v1

    mul-float/2addr v1, v0

    iput v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconHeight:F

    return-void
.end method

.method private final setPivotXY()V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$launcherIconBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$smallestSize:F

    div-float/2addr v0, v1

    iget-boolean v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->isCancelAnim:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->endCrop:F

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->startCrop:F

    :goto_0
    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v1

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->mCropRatio:F

    mul-float/2addr v2, v3

    mul-float/2addr v2, v0

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    iget v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->mCropRatio:F

    mul-float/2addr v3, v1

    mul-float/2addr v3, v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$launcherIconBounds:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v2

    const/4 v2, 0x1

    int-to-float v2, v2

    sub-float/2addr v2, v0

    div-float/2addr v4, v2

    iput v4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->pivotX:F

    iget v0, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v3

    div-float/2addr v0, v2

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->pivotY:F

    return-void
.end method

.method private final setScaleForAppWindow()V
    .locals 3

    iget v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconWidth:F

    iget v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowWidth:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconHeight:F

    iget v2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowHeight:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scale:F

    return-void
.end method

.method private final setViewWidthAndHeight()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->setIconWidthAndHeight()V

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->setWindowWidthAndHeight()V

    return-void
.end method

.method private final setWindowWidthAndHeight()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->isLandscape:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowWidth:I

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowHeight:I

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowWidth:I

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowHeight:I

    :goto_0
    return-void
.end method

.method private final updateFloatingIconBounds()Landroid/graphics/RectF;
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->floatingIconBounds:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->crop:Landroid/graphics/Rect;

    iget v3, v2, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scale:F

    mul-float/2addr v3, v4

    add-float/2addr v3, v1

    iput v3, v0, Landroid/graphics/RectF;->left:F

    iget v1, v0, Landroid/graphics/RectF;->top:F

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    mul-float/2addr v2, v4

    add-float/2addr v2, v1

    iput v2, v0, Landroid/graphics/RectF;->top:F

    iget v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowHeight:I

    int-to-float v1, v1

    mul-float/2addr v1, v4

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowWidth:I

    int-to-float p0, p0

    mul-float/2addr p0, v4

    add-float/2addr p0, v3

    iput p0, v0, Landroid/graphics/RectF;->right:F

    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0, v0}, Landroid/graphics/RectF;->inset(FF)V

    return-object p0
.end method


# virtual methods
.method public getAppTargets()[Landroid/view/RemoteAnimationTarget;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$appTargets:[Landroid/view/RemoteAnimationTarget;

    return-object p0
.end method

.method public getCornerRadius()F
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result p0

    return p0
.end method

.method public final getCroppedSize()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public getCurrentRect()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->floatingIconBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getFloatingIconBounds()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->floatingIconBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method public getFloatingIconView()Lcom/honeyspace/transition/floating/FloatingIconView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$floatingView:Lcom/honeyspace/transition/floating/FloatingIconView;

    return-object p0
.end method

.method public final getIconAlpha()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getIconScale()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getMatrix()Landroid/graphics/Matrix;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->matrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method public final getOtherWindowScale()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->otherWindowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "otherWindowScale"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getScaleDuration()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scaleDuration:J

    return-wide v0
.end method

.method public final getScaleInterpolator()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scaleInterpolator:Landroid/view/animation/Interpolator;

    return-object p0
.end method

.method public final getWallpaperScale()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->wallpaperScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public getWallpaperTargets()[Landroid/view/RemoteAnimationTarget;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWallpaperScaleAnimEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$isTranslucent:Z

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$wallpapers:[Landroid/view/RemoteAnimationTarget;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final getWindowAlpha()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getWindowRadius()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getWindowScale()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public onCancel(JZ)V
    .locals 10

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->isCancelAnim:Z

    if-eqz p3, :cond_0

    iput-boolean v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->cancelWithoutFiv:Z

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->initCancelCropVariables()V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->cancelledRadius:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scaleInterpolator:Landroid/view/animation/Interpolator;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_TO()F

    move-result v3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_START_DELAY_MS()J

    move-result-wide v4

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_DURATION_MS()J

    move-result-wide v6

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    const-wide/16 v4, 0x0

    iget-object v8, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scaleInterpolator:Landroid/view/animation/Interpolator;

    move-object v0, v9

    move-wide v6, p1

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_WINDOW_EXIT_SCALE_TO()F

    move-result v3

    iget-object v8, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scaleInterpolator:Landroid/view/animation/Interpolator;

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scale:F

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WITHOUT_ICON_SCALE_FROM()F

    move-result v1

    mul-float v2, v1, v0

    iget v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scale:F

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WITHOUT_ICON_SCALE_TO()F

    move-result v1

    mul-float v3, v1, v0

    iget-object v8, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scaleInterpolator:Landroid/view/animation/Interpolator;

    move-object v0, v9

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    invoke-virtual {p0, v9}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->setOtherWindowScale(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->wallpaperScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WALLPAPER_ENTER_SCALE_TO()F

    move-result v3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WALLPAPER_ENTER_SCALE_START_DELAY_MS()J

    move-result-wide v4

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WALLPAPER_ENTER_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->wallpaperScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->endCrop:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_START_DELAY_MS()J

    move-result-wide v4

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget v2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->cancelledRadius:F

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$initialWindowRadius:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_START_DELAY_MS()J

    move-result-wide v4

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    const/16 v0, 0x32

    int-to-long v0, v0

    sub-long v0, p1, v0

    const/4 v2, 0x3

    int-to-long v2, v2

    div-long v4, v0, v2

    sub-long v6, v0, v4

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO()F

    move-result v3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public onUpdate(FZ)V
    .locals 11

    iget-object p2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$floatingView:Lcom/honeyspace/transition/floating/FloatingIconView;

    invoke-virtual {p2}, Lcom/honeyspace/transition/floating/FloatingIconView;->getFinalPosition()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/RectF;

    iget-boolean v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->isCancelAnim:Z

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$launcherIconBounds:Landroid/graphics/RectF;

    invoke-virtual {p2, v0}, Landroid/graphics/RectF;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$launcherIconBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->setPivotXY()V

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->setViewWidthAndHeight()V

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->setCropForTarget()V

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->setScaleForAppWindow()V

    new-instance p2, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$appTargets:[Landroid/view/RemoteAnimationTarget;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_a

    :goto_0
    add-int/lit8 v1, v0, -0x1

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$appTargets:[Landroid/view/RemoteAnimationTarget;

    aget-object v0, v2, v0

    iget-object v2, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v3, "target.leash"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    iget v3, v0, Landroid/view/RemoteAnimationTarget;->mode:I

    if-nez v3, :cond_8

    iget-boolean v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->cancelWithoutFiv:Z

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->getOtherWindowScale()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v4

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->getOtherWindowScale()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v5

    iget-object v6, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->centerX()I

    move-result v6

    int-to-float v6, v6

    iget-object v7, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/Matrix;->setScale(FFFF)V

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v3}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFloatingIconViewEnabled()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->matrix:Landroid/graphics/Matrix;

    iget v4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scale:F

    iget v5, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->pivotX:F

    iget v6, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->pivotY:F

    invoke-virtual {v3, v4, v4, v5, v6}, Landroid/graphics/Matrix;->setScale(FFFF)V

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->matrix:Landroid/graphics/Matrix;

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->floatingIconBounds:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$windowTargetBounds:Landroid/graphics/Rect;

    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v3, v4, v6}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    goto :goto_1

    :cond_2
    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->matrix:Landroid/graphics/Matrix;

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v4}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v4

    iget-object v5, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v5}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v5

    iget v6, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->pivotX:F

    iget v7, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->pivotY:F

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/Matrix;->setScale(FFFF)V

    :goto_1
    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v3}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFloatingIconViewEnabled()Z

    move-result v3

    if-eqz v3, :cond_3

    :try_start_0
    iget-object v3, v0, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    invoke-static {v3}, Lcom/android/systemui/shared/launcher/TaskInfoCompat;->isTopTransparentActivity(Landroid/app/TaskInfo;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const/4 v3, 0x0

    :goto_2
    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$floatingView:Lcom/honeyspace/transition/floating/FloatingIconView;

    invoke-direct {p0, v3}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->getFloatingIconAlpha(Z)F

    move-result v5

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->updateFloatingIconBounds()Landroid/graphics/RectF;

    move-result-object v6

    const v8, 0x3f19999a    # 0.6f

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v3}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v3

    iget v7, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scale:F

    mul-float v9, v3, v7

    iget-boolean v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->isCancelAnim:Z

    xor-int/lit8 v10, v3, 0x1

    move v7, p1

    invoke-virtual/range {v4 .. v10}, Lcom/honeyspace/transition/floating/FloatingIconView;->update(FLandroid/graphics/RectF;FFFZ)V

    :cond_3
    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v3}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v3

    iget-boolean v4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->cancelWithoutFiv:Z

    if-eqz v4, :cond_4

    iget v4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->cancelledRadius:F

    goto :goto_3

    :cond_4
    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v4}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFloatingIconViewEnabled()Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v4}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v4

    goto :goto_3

    :cond_5
    iget v4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$finalWindowRadius:F

    :goto_3
    iget-object v5, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v5}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v5

    iget-object v6, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {v6}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFloatingIconViewEnabled()Z

    move-result v6

    if-eqz v6, :cond_6

    iget-boolean v6, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->cancelWithoutFiv:Z

    if-nez v6, :cond_6

    iget-object v6, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->crop:Landroid/graphics/Rect;

    goto :goto_4

    :cond_6
    iget-object v6, v0, Landroid/view/RemoteAnimationTarget;->screenSpaceBounds:Landroid/graphics/Rect;

    :goto_4
    invoke-virtual {v5, v6}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setWindowCrop(Landroid/graphics/Rect;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v5

    invoke-virtual {v5, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setCornerRadius(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    iget-object v0, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-virtual {v0}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setShow()Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    :cond_7
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->floatingIconBounds:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->crop:Landroid/graphics/Rect;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "window alpha : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, ", current rect : "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", crop rect : "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_5

    :cond_8
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v2, v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    :goto_5
    if-gez v1, :cond_9

    goto :goto_6

    :cond_9
    move v0, v1

    goto/16 :goto_0

    :cond_a
    :goto_6
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->$surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-virtual {p0, p2}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;->scheduleApply(Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    return-void
.end method

.method public final setCroppedSize(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->croppedSize:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setIconAlpha(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setIconScale(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->iconScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setOtherWindowScale(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->otherWindowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setScaleInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->scaleInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWallpaperScale(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->wallpaperScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setWindowAlpha(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setWindowRadius(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setWindowScale(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;->windowScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method
