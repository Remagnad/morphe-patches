.class public final Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;
.super Lcom/honeyspace/transition/utils/MultiValueUpdateListener;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createWidgetCloseMultiValueAnimation(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;Landroid/view/View;)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $apps:[Landroid/view/RemoteAnimationTarget;

.field final synthetic $floatingView:Lcom/honeyspace/transition/floating/FloatingWidgetView;

.field final synthetic $homeTargetRect:Landroid/graphics/RectF;

.field final synthetic $rotationChange:I

.field final synthetic $surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

.field final synthetic $targetRect:Landroid/graphics/RectF;

.field final synthetic $windowTargetBounds:Landroid/graphics/RectF;

.field private appWindowScaleWithWidget:F

.field private backgroundAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private cropWithWidget:Landroid/graphics/Rect;

.field private final currentWindowBounds:Landroid/graphics/RectF;

.field private diffX:F

.field private diffY:F

.field private dxWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private dyWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private final floatingViewBounds:Landroid/graphics/RectF;

.field private heightWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private final refWindowBounds:Landroid/graphics/RectF;

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

.field private final vMatrix:Landroid/graphics/Matrix;

.field private final wMatrix:Landroid/graphics/Matrix;

.field private widgetAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private widthWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private windowAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private windowRadiusWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;


# direct methods
.method public constructor <init>(Landroid/graphics/RectF;Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;FFLandroid/graphics/RectF;Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/graphics/RectF;[Landroid/view/RemoteAnimationTarget;ILcom/honeyspace/transition/utils/SurfaceTransactionApplier;)V
    .locals 14

    move-object v9, p0

    move-object v0, p1

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$homeTargetRect:Landroid/graphics/RectF;

    move-object/from16 v10, p2

    iput-object v10, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    move-object/from16 v11, p5

    iput-object v11, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    move-object/from16 v1, p6

    iput-object v1, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$floatingView:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    move-object/from16 v1, p7

    iput-object v1, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$targetRect:Landroid/graphics/RectF;

    move-object/from16 v1, p8

    iput-object v1, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$apps:[Landroid/view/RemoteAnimationTarget;

    move/from16 v1, p9

    iput v1, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$rotationChange:I

    move-object/from16 v1, p10

    iput-object v1, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-direct {p0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;-><init>()V

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->wMatrix:Landroid/graphics/Matrix;

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->vMatrix:Landroid/graphics/Matrix;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->currentWindowBounds:Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->refWindowBounds:Landroid/graphics/RectF;

    new-instance v12, Landroid/graphics/RectF;

    invoke-direct {v12, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iput-object v12, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->floatingViewBounds:Landroid/graphics/RectF;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->appWindowScaleWithWidget:F

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->cropWithWidget:Landroid/graphics/Rect;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_ALPHA_FROM_KEY()F

    move-result v2

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_ALPHA_TO_KEY()F

    move-result v3

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_ALPHA_DELAY_KEY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_ALPHA_DURATION_MS_KEY()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_ALPHA_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->widgetAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_FROM_KEY()F

    move-result v2

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_TO_KEY()F

    move-result v3

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DELAY_KEY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DURATION_MS_KEY()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->backgroundAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WINDOW_ALPHA_FROM_KEY()F

    move-result v2

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WINDOW_ALPHA_TO_KEY()F

    move-result v3

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WINDOW_ALPHA_DELAY_KEY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WINDOW_ALPHA_DURATION_MS_KEY()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->windowAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x177

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    move/from16 v2, p3

    move/from16 v3, p4

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->windowRadiusWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v12}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_DX_DELAY_KEY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_DX_DURATION_MS_KEY()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_DX_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->dxWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {v12}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_DY_DELAY_KEY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_DY_DURATION_MS_KEY()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_DY_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->dyWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v13, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DELAY_KEY()J

    move-result-wide v4

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DURATION_MS_KEY()J

    move-result-wide v6

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v8

    move-object v0, v13

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v13, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->widthWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {v12}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DELAY_KEY()J

    move-result-wide v3

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DURATION_MS_KEY()J

    move-result-wide v5

    invoke-static/range {p2 .. p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;

    move-result-object v7

    move-object p1, v0

    move-object/from16 p2, p0

    move/from16 p3, v1

    move/from16 p4, v2

    move-wide/from16 p5, v3

    move-wide/from16 p7, v5

    move-object/from16 p9, v7

    invoke-direct/range {p1 .. p9}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->heightWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method private final setWidgetBounds(FF)V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->floatingViewBounds:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->dxWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->widthWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    add-float/2addr v1, p1

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->dyWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v2

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->heightWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v4}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v4

    div-float/2addr v4, v3

    sub-float/2addr v2, v4

    add-float/2addr v2, p2

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->dxWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v4}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v4

    iget-object v5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->widthWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v5}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v5

    div-float/2addr v5, v3

    add-float/2addr v5, v4

    add-float/2addr v5, p1

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->dyWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {p1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result p1

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->heightWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v4}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v4

    div-float/2addr v4, v3

    add-float/2addr v4, p1

    add-float/2addr v4, p2

    invoke-virtual {v0, v1, v2, v5, v4}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->floatingViewBounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    iget-object p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p2

    div-float/2addr p1, p2

    iput p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->appWindowScaleWithWidget:F

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->rint(D)D

    move-result-wide p1

    double-to-float p1, p1

    float-to-int p1, p1

    iget-object p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->floatingViewBounds:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    iget v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->appWindowScaleWithWidget:F

    div-float/2addr p2, v0

    float-to-double v0, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v0

    double-to-float p2, v0

    float-to-int p2, p2

    iget v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$rotationChange:I

    rem-int/lit8 v1, v0, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    if-ne v0, v3, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    int-to-float v1, p2

    sub-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v0

    double-to-float v0, v0

    float-to-int v0, v0

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->cropWithWidget:Landroid/graphics/Rect;

    add-int/2addr p2, v0

    invoke-virtual {p0, v0, v2, p2, p1}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->cropWithWidget:Landroid/graphics/Rect;

    invoke-virtual {p0, v2, v2, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    :goto_1
    return-void
.end method


# virtual methods
.method public final getBackgroundAlphaWithWidget()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->backgroundAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getCurrentWindowBounds()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->currentWindowBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getDiffX()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->diffX:F

    return p0
.end method

.method public final getDiffY()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->diffY:F

    return p0
.end method

.method public final getFloatingViewBounds()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->floatingViewBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getRefWindowBounds()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->refWindowBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getVMatrix()Landroid/graphics/Matrix;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->vMatrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method public final getWMatrix()Landroid/graphics/Matrix;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->wMatrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method public final getWidgetAlphaWithWidget()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->widgetAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getWindowAlphaWithWidget()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->windowAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public onUpdate(FZ)V
    .locals 12

    iget-object p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$floatingView:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    invoke-virtual {p2}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->getFinalPosition()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$targetRect:Landroid/graphics/RectF;

    invoke-virtual {p2, v0}, Landroid/graphics/RectF;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$homeTargetRect:Landroid/graphics/RectF;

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

    iget v0, p2, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$homeTargetRect:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v2

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->diffX:F

    iget p2, p2, Landroid/graphics/RectF;->top:F

    iget v0, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p2, v0

    iput p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->diffY:F

    :cond_0
    iget p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->diffX:F

    iget v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->diffY:F

    invoke-direct {p0, p2, v0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->setWidgetBounds(FF)V

    new-instance p2, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$apps:[Landroid/view/RemoteAnimationTarget;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_5

    :goto_0
    add-int/lit8 v1, v0, -0x1

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$apps:[Landroid/view/RemoteAnimationTarget;

    aget-object v0, v2, v0

    iget-object v2, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v3, "target.leash"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    iget v3, v0, Landroid/view/RemoteAnimationTarget;->mode:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    iget v5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$rotationChange:I

    invoke-virtual {v0, v3, v5}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->transformMatrix(Landroid/graphics/RectF;I)Landroid/graphics/Matrix;

    move-result-object v0

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->currentWindowBounds:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->refWindowBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v3, v5}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->wMatrix:Landroid/graphics/Matrix;

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$rotationChange:I

    iget-object v5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    rem-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_1

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    goto :goto_1

    :cond_1
    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    :goto_1
    new-instance v6, Landroid/graphics/RectF;

    const/4 v7, 0x0

    invoke-direct {v6, v7, v7, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->currentWindowBounds:Landroid/graphics/RectF;

    sget-object v5, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v0, v6, v3, v5}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->vMatrix:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->floatingViewBounds:Landroid/graphics/RectF;

    iget v5, v3, Landroid/graphics/RectF;->left:F

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v5, v3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->appWindowScaleWithWidget:F

    iget-object v5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->floatingViewBounds:Landroid/graphics/RectF;

    iget v6, v5, Landroid/graphics/RectF;->left:F

    iget v5, v5, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v3, v3, v6, v5}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->vMatrix:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->refWindowBounds:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v3, v5}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    iget-object v6, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$floatingView:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    iget-object v7, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->floatingViewBounds:Landroid/graphics/RectF;

    const/high16 v8, 0x3f800000    # 1.0f

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->widgetAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v9

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->backgroundAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v10

    int-to-float v0, v4

    sub-float v11, v0, p1

    invoke-virtual/range {v6 .. v11}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->update(Landroid/graphics/RectF;FFFF)V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->windowAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v0

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->wMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->cropWithWidget:Landroid/graphics/Rect;

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setWindowCrop(Landroid/graphics/Rect;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->windowRadiusWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v3}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v3

    iget v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->appWindowScaleWithWidget:F

    div-float/2addr v3, v4

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setCornerRadius(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->floatingViewBounds:Landroid/graphics/RectF;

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

    goto :goto_2

    :cond_2
    iget v0, v0, Landroid/view/RemoteAnimationTarget;->mode:I

    if-nez v0, :cond_3

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v2, v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    :cond_3
    :goto_2
    if-gez v1, :cond_4

    goto :goto_3

    :cond_4
    move v0, v1

    goto/16 :goto_0

    :cond_5
    :goto_3
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->$surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-virtual {p0, p2}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;->scheduleApply(Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    return-void
.end method

.method public final setBackgroundAlphaWithWidget(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->backgroundAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setDiffX(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->diffX:F

    return-void
.end method

.method public final setDiffY(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->diffY:F

    return-void
.end method

.method public final setWidgetAlphaWithWidget(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->widgetAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method

.method public final setWindowAlphaWithWidget(Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;->windowAlphaWithWidget:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method
