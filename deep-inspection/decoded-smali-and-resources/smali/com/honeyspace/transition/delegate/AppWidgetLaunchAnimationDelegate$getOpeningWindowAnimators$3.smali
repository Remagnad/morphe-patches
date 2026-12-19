.class public final Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;
.super Lcom/honeyspace/transition/utils/MultiValueUpdateListener;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->getOpeningWindowAnimators([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Z)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $appTargets:[Landroid/view/RemoteAnimationTarget;

.field final synthetic $appTargetsAreTranslucent:Z

.field final synthetic $appWindowCrop:Landroid/graphics/Rect;

.field final synthetic $floatingView:Lcom/honeyspace/transition/floating/FloatingWidgetView;

.field final synthetic $matrix:Landroid/graphics/Matrix;

.field final synthetic $surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

.field final synthetic $widgetBackgroundBounds:Landroid/graphics/RectF;

.field final synthetic $windowTargetBounds:Landroid/graphics/Rect;

.field private appWindowScale:F

.field private cornerRadiusProgress:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private dx:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private dy:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private final floatingWidgetBounds:Landroid/graphics/RectF;

.field private height:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private previewAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

.field private final wallpaperScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private widgetFallbackBackgroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private widgetForegroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private width:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;


# direct methods
.method public constructor <init>(Landroid/graphics/RectF;Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;FLandroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Matrix;Z[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/floating/FloatingWidgetView;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;)V
    .locals 14

    move-object v9, p0

    move-object v10, p1

    iput-object v10, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$widgetBackgroundBounds:Landroid/graphics/RectF;

    move-object/from16 v11, p2

    iput-object v11, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    move-object/from16 v12, p4

    iput-object v12, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$windowTargetBounds:Landroid/graphics/Rect;

    move-object/from16 v0, p5

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$appWindowCrop:Landroid/graphics/Rect;

    move-object/from16 v0, p6

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$matrix:Landroid/graphics/Matrix;

    move/from16 v0, p7

    iput-boolean v0, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$appTargetsAreTranslucent:Z

    move-object/from16 v0, p8

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$appTargets:[Landroid/view/RemoteAnimationTarget;

    move-object/from16 v0, p9

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$floatingView:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    move-object/from16 v0, p10

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-direct {p0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;-><init>()V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->floatingWidgetBounds:Landroid/graphics/RectF;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->appWindowScale:F

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_ALPHA_FROM()F

    move-result v2

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_ALPHA_TO()F

    move-result v3

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_ALPHA_DELAY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_ALPHA_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->widgetForegroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_FROM()F

    move-result v2

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_TO()F

    move-result v3

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DELAY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->widgetFallbackBackgroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WINDOW_ALPHA_FROM()F

    move-result v2

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WINDOW_ALPHA_TO()F

    move-result v3

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WINDOW_ALPHA_DELAY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WINDOW_ALPHA_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WINDOW_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->previewAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WINDOW_RADIUS_FROM()F

    move-result v0

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTarget$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float v2, v0, v1

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WINDOW_RADIUS_DELAY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WINDOW_RADIUS_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WINDOW_RADIUS_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    move-object v1, p0

    move/from16 v3, p3

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_FROM()F

    move-result v2

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_TO()F

    move-result v3

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DELAY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->cornerRadiusProgress:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    int-to-float v3, v0

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_DX_DELAY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_DX_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_DX_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dx:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    int-to-float v3, v0

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_DY_DELAY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_DY_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_DY_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dy:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v3, v0

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DELAY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->width:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v3, v0

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DELAY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DURATION_MS()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->height:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_WALLPAPER_EXIT_SCALE_FROM()F

    move-result v1

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_WALLPAPER_EXIT_SCALE_TO()F

    move-result v2

    const-wide/16 v3, 0x0

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_WALLPAPER_EXIT_SCALE_DURATION_MS()J

    move-result-wide v5

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_WALLPAPER_EXIT_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v7

    move-object p1, v0

    move-object/from16 p2, p0

    move/from16 p3, v1

    move/from16 p4, v2

    move-wide/from16 p5, v3

    move-wide/from16 p7, v5

    move-object/from16 p9, v7

    invoke-direct/range {p1 .. p9}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->wallpaperScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void

    :cond_0
    const-string v0, "target"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method


# virtual methods
.method public final getAppWindowScale()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->appWindowScale:F

    return p0
.end method

.method public final getCornerRadiusProgress()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->cornerRadiusProgress:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getDx()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dx:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getDy()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dy:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getFloatingWidgetBounds()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->floatingWidgetBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getHeight()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->height:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getPreviewAlpha()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->previewAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getWallpaperScale()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->wallpaperScale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getWidgetFallbackBackgroundAlpha()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->widgetFallbackBackgroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getWidgetForegroundAlpha()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->widgetForegroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getWidth()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->width:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getWindowRadius()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public onCancel(JZ)V
    .locals 11

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->widgetForegroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_ALPHA_TO_KEY()F

    move-result v3

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_ALPHA_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->widgetForegroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->widgetFallbackBackgroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_TO_KEY()F

    move-result v3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DELAY_KEY()J

    move-result-wide v4

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    move-wide v6, p1

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->widgetFallbackBackgroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$floatingView:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    invoke-virtual {v0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->getInitialCornerRadius()F

    move-result v3

    const-wide/16 v4, 0x0

    sget-object v10, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v10}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->cornerRadiusProgress:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v10}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->cornerRadiusProgress:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dx:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$widgetBackgroundBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_DX_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dx:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dy:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$widgetBackgroundBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_DY_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dy:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->width:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$widgetBackgroundBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->width:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->height:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$widgetBackgroundBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->height:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    const/16 v0, 0x3e

    int-to-long v0, v0

    sub-long v0, p1, v0

    const/4 v2, 0x3

    int-to-long v2, v2

    div-long v4, v0, v2

    sub-long v6, v0, v4

    new-instance v9, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->previewAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WINDOW_ALPHA_TO_KEY()F

    move-result v3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v9

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v9, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->previewAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public onUpdate(FZ)V
    .locals 8

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->floatingWidgetBounds:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dx:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {p2}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result p2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->width:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float/2addr p2, v0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dy:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v0

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->height:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    div-float/2addr v2, v1

    sub-float/2addr v0, v2

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dx:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->width:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v3}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v3

    div-float/2addr v3, v1

    add-float/2addr v3, v2

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dy:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->height:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v4}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v4

    div-float/2addr v4, v1

    add-float/2addr v4, v2

    invoke-virtual {p1, p2, v0, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->floatingWidgetBounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    iget-object p2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p1, p2

    iput p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->appWindowScale:F

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$appWindowCrop:Landroid/graphics/Rect;

    iget-object p2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result p2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->floatingWidgetBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    iget v1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->appWindowScale:F

    div-float/2addr v0, v1

    invoke-static {v0}, Ltm/a;->m0(F)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, p2, v0}, Landroid/graphics/Rect;->set(IIII)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$matrix:Landroid/graphics/Matrix;

    iget-object p2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->floatingWidgetBounds:Landroid/graphics/RectF;

    iget v0, p2, Landroid/graphics/RectF;->left:F

    iget p2, p2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$matrix:Landroid/graphics/Matrix;

    iget p2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->appWindowScale:F

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->floatingWidgetBounds:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget v0, v0, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, p2, p2, v1, v0}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    iget-boolean p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$appTargetsAreTranslucent:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    int-to-float p1, p1

    iget-object p2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->previewAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {p2}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result p2

    sub-float/2addr p1, p2

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_0
    new-instance p2, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$appTargets:[Landroid/view/RemoteAnimationTarget;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_3

    :goto_1
    add-int/lit8 v6, v0, -0x1

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$appTargets:[Landroid/view/RemoteAnimationTarget;

    aget-object v0, v1, v0

    iget-object v1, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v2, "target.leash"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v7

    iget v0, v0, Landroid/view/RemoteAnimationTarget;->mode:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$floatingView:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->floatingWidgetBounds:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->widgetForegroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v3

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->widgetFallbackBackgroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v4

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->cornerRadiusProgress:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v5

    move v2, p1

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->update(Landroid/graphics/RectF;FFFF)V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$matrix:Landroid/graphics/Matrix;

    invoke-virtual {v7, v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$appWindowCrop:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setWindowCrop(Landroid/graphics/Rect;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->previewAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v1

    iget v2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->appWindowScale:F

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setCornerRadius(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    :cond_1
    if-gez v6, :cond_2

    goto :goto_2

    :cond_2
    move v0, v6

    goto :goto_1

    :cond_3
    :goto_2
    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->previewAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->floatingWidgetBounds:Landroid/graphics/RectF;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "previewAlpha : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", current rect : "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->$surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-virtual {p0, p2}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;->scheduleApply(Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    return-void
.end method

.method public final setAppWindowScale(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->appWindowScale:F

    return-void
.end method

.method public final setCornerRadiusProgress(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->cornerRadiusProgress:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setDx(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dx:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setDy(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->dy:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setHeight(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->height:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setPreviewAlpha(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->previewAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setWidgetFallbackBackgroundAlpha(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->widgetFallbackBackgroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setWidgetForegroundAlpha(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->widgetForegroundAlpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setWidth(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->width:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setWindowRadius(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;->windowRadius:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method
