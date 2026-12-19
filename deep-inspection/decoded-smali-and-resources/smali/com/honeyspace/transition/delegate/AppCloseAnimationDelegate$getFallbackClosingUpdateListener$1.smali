.class public final Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;
.super Lcom/honeyspace/transition/utils/MultiValueUpdateListener;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getFallbackClosingUpdateListener(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Z)Lcom/honeyspace/transition/utils/MultiValueUpdateListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $appTargets:[Landroid/view/RemoteAnimationTarget;

.field final synthetic $fromScale:F

.field final synthetic $matrix:Landroid/graphics/Matrix;

.field final synthetic $nonApps:[Landroid/view/RemoteAnimationTarget;

.field final synthetic $surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

.field final synthetic $windowCornerRadius:F

.field final synthetic $windowTargetBounds:Landroid/graphics/RectF;

.field private final alpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

.field private final scale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Z[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Matrix;FLandroid/graphics/RectF;F[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;)V
    .locals 11

    move-object v9, p0

    move-object v0, p3

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$appTargets:[Landroid/view/RemoteAnimationTarget;

    move-object v0, p4

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$matrix:Landroid/graphics/Matrix;

    move/from16 v0, p5

    iput v0, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$fromScale:F

    move-object/from16 v0, p6

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    move/from16 v0, p7

    iput v0, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$windowCornerRadius:F

    move-object/from16 v0, p8

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$nonApps:[Landroid/view/RemoteAnimationTarget;

    move-object/from16 v0, p9

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-direct {p0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;-><init>()V

    new-instance v10, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WITHOUT_ICON_SCALE_FROM()F

    move-result v2

    if-eqz p2, :cond_0

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_WINDOW_EXIT_SCALE_TO()F

    move-result v0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WITHOUT_ICON_SCALE_TO()F

    move-result v0

    :goto_0
    move v3, v0

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WITHOUT_ICON_SCALE_START_DELAY_MS()J

    move-result-wide v4

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WITHOUT_ICON_SCALE_DURATION_MS()J

    move-result-wide v6

    if-eqz p2, :cond_1

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v0

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WITHOUT_ICON_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v0

    :goto_1
    move-object v8, v0

    move-object v0, v10

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v10, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->scale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    new-instance v0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_ALPHA_FROM()F

    move-result v1

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_ALPHA_TO()F

    move-result v2

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WITHOUT_ICON_ALPHA_START_DELAY()J

    move-result-wide v3

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WITHOUT_ICON_ALPHA_DURATION_MS()J

    move-result-wide v5

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WITHOUT_ICON_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;

    move-result-object v7

    move-object p1, v0

    move-object p2, p0

    move p3, v1

    move p4, v2

    move-wide/from16 p5, v3

    move-wide/from16 p7, v5

    move-object/from16 p9, v7

    invoke-direct/range {p1 .. p9}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;-><init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V

    iput-object v0, v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->alpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-void
.end method


# virtual methods
.method public final getAlpha()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->alpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public final getScale()Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->scale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    return-object p0
.end method

.method public onUpdate(FZ)V
    .locals 7

    new-instance p1, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {p1}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$appTargets:[Landroid/view/RemoteAnimationTarget;

    array-length p2, p2

    add-int/lit8 p2, p2, -0x1

    if-ltz p2, :cond_3

    :goto_0
    add-int/lit8 v0, p2, -0x1

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$appTargets:[Landroid/view/RemoteAnimationTarget;

    aget-object p2, v1, p2

    iget-object v1, p2, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v2, "target.leash"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v1

    iget v2, p2, Landroid/view/RemoteAnimationTarget;->mode:I

    if-eqz v2, :cond_1

    const/4 v3, 0x1

    if-eq v2, v3, :cond_0

    goto :goto_1

    :cond_0
    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$matrix:Landroid/graphics/Matrix;

    iget-object v3, p2, Landroid/view/RemoteAnimationTarget;->screenSpaceBounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget-object v4, p2, Landroid/view/RemoteAnimationTarget;->screenSpaceBounds:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Matrix;->setTranslate(FF)V

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$matrix:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->scale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v3}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v3

    iget v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$fromScale:F

    mul-float/2addr v3, v4

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->scale:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v4}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v4

    iget v5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$fromScale:F

    mul-float/2addr v4, v5

    iget-object v5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget-object v6, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$windowTargetBounds:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$matrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v1

    iget-object p2, p2, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    invoke-virtual {v1, p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setWindowCrop(Landroid/graphics/Rect;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object p2

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->alpha:Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getValue()F

    move-result v1

    invoke-virtual {p2, v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object p2

    iget v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$windowCornerRadius:F

    invoke-virtual {p2, v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setCornerRadius(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    goto :goto_1

    :cond_1
    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v1, p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object p2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p2, v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    :goto_1
    if-gez v0, :cond_2

    goto :goto_2

    :cond_2
    move p2, v0

    goto :goto_0

    :cond_3
    :goto_2
    iget-object p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$nonApps:[Landroid/view/RemoteAnimationTarget;

    if-eqz p2, :cond_4

    array-length v0, p2

    const/4 v1, 0x0

    :goto_3
    if-ge v1, v0, :cond_4

    aget-object v2, p2, v1

    iget-object v2, v2, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v3, "it.leash"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;->$surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;->scheduleApply(Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    return-void
.end method
