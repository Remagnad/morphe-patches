.class public Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;
.super Lcom/honeyspace/transition/anim/RectFSpringAnim;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;,
        Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;
    }
.end annotation


# static fields
.field private static final END_PROGRESS:F = 1.0f

.field private static final TAG:Ljava/lang/String; = "SwipePipToHomeAnimator"

.field private static final WALLPAPER_SCALE_MAX:F = 1.1f


# instance fields
.field private final mAppBounds:Landroid/graphics/Rect;

.field private final mComponentName:Landroid/content/ComponentName;

.field private final mCurrentBounds:Landroid/graphics/Rect;

.field private final mCurrentBoundsF:Landroid/graphics/RectF;

.field private final mDestinationBounds:Landroid/graphics/Rect;

.field private final mDestinationBoundsTransformed:Landroid/graphics/Rect;

.field private final mFromRotation:I

.field private mHasAnimationEnded:Z

.field private final mHomeToWindowPositionMap:Landroid/graphics/Matrix;

.field private final mInsetsEvaluator:Landroid/animation/RectEvaluator;

.field private final mLeash:Landroid/view/SurfaceControl;

.field private mPipContentOverlay:Lcom/android/wm/shell/pip/j;

.field private final mSourceHintRectInsets:Landroid/graphics/Rect;

.field private final mSourceInsets:Landroid/graphics/Rect;

.field private final mSourceRectHint:Landroid/graphics/Rect;

.field private final mStartBounds:Landroid/graphics/Rect;

.field private final mSurfaceTransactionHelper:Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;

.field private final mTaskId:I

.field private final mWallpaper:Landroid/view/SurfaceControl;


# direct methods
.method private constructor <init>(Landroid/content/Context;ILandroid/content/ComponentName;ILandroid/view/SurfaceControl;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Matrix;Landroid/graphics/RectF;Landroid/graphics/Rect;ILandroid/graphics/Rect;IILandroid/view/View;Landroid/view/SurfaceControl;)V
    .locals 13

    move-object v0, p0

    move-object/from16 v1, p5

    move-object/from16 v2, p7

    move-object/from16 v3, p9

    move-object/from16 v4, p12

    .line 2
    new-instance v5, Lcom/honeyspace/transition/anim/RectFSpringAnim$DefaultSpringConfig;

    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6, v4}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 3
    invoke-virtual/range {p7 .. p7}, Landroid/graphics/Rect;->height()I

    move-result v7

    move-object v8, p1

    invoke-direct {v5, p1, v3, v6, v7}, Lcom/honeyspace/transition/anim/RectFSpringAnim$DefaultSpringConfig;-><init>(Landroid/content/Context;Landroid/graphics/RectF;Landroid/graphics/RectF;I)V

    .line 4
    invoke-direct {p0, v5}, Lcom/honeyspace/transition/anim/RectFSpringAnim;-><init>(Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;)V

    .line 5
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    iput-object v5, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSourceRectHint:Landroid/graphics/Rect;

    .line 6
    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    iput-object v6, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    .line 7
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    iput-object v7, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mHomeToWindowPositionMap:Landroid/graphics/Matrix;

    .line 8
    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9}, Landroid/graphics/Rect;-><init>()V

    iput-object v9, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mStartBounds:Landroid/graphics/Rect;

    .line 9
    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    iput-object v10, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mCurrentBoundsF:Landroid/graphics/RectF;

    .line 10
    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    iput-object v10, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mCurrentBounds:Landroid/graphics/Rect;

    .line 11
    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    iput-object v10, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mDestinationBounds:Landroid/graphics/Rect;

    .line 12
    new-instance v11, Landroid/animation/RectEvaluator;

    new-instance v12, Landroid/graphics/Rect;

    invoke-direct {v12}, Landroid/graphics/Rect;-><init>()V

    invoke-direct {v11, v12}, Landroid/animation/RectEvaluator;-><init>(Landroid/graphics/Rect;)V

    iput-object v11, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mInsetsEvaluator:Landroid/animation/RectEvaluator;

    .line 13
    new-instance v11, Landroid/graphics/Rect;

    invoke-direct {v11}, Landroid/graphics/Rect;-><init>()V

    iput-object v11, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSourceInsets:Landroid/graphics/Rect;

    .line 14
    new-instance v11, Landroid/graphics/Rect;

    invoke-direct {v11}, Landroid/graphics/Rect;-><init>()V

    iput-object v11, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mDestinationBoundsTransformed:Landroid/graphics/Rect;

    move v12, p2

    .line 15
    iput v12, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mTaskId:I

    move-object/from16 v12, p3

    .line 16
    iput-object v12, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mComponentName:Landroid/content/ComponentName;

    .line 17
    iput-object v1, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mLeash:Landroid/view/SurfaceControl;

    .line 18
    invoke-virtual {v6, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    move-object/from16 v12, p8

    .line 19
    invoke-virtual {v7, v12}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 20
    invoke-virtual {v3, v9}, Landroid/graphics/RectF;->round(Landroid/graphics/Rect;)V

    move-object/from16 v3, p10

    .line 21
    invoke-virtual {v10, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    move/from16 v7, p11

    .line 22
    iput v7, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mFromRotation:I

    .line 23
    invoke-virtual {v11, v4}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 24
    new-instance v4, Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;

    move/from16 v7, p13

    move/from16 v9, p14

    invoke-direct {v4, v7, v9}, Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;-><init>(II)V

    iput-object v4, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSurfaceTransactionHelper:Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;

    move-object/from16 v4, p16

    .line 25
    iput-object v4, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mWallpaper:Landroid/view/SurfaceControl;

    if-eqz p6, :cond_1

    .line 26
    invoke-virtual/range {p6 .. p6}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual/range {p10 .. p10}, Landroid/graphics/Rect;->width()I

    move-result v7

    if-lt v4, v7, :cond_0

    .line 27
    invoke-virtual/range {p6 .. p6}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-virtual/range {p10 .. p10}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-ge v4, v3, :cond_1

    :cond_0
    const/4 v3, 0x0

    goto :goto_0

    :cond_1
    move-object/from16 v3, p6

    :goto_0
    if-nez v3, :cond_3

    .line 28
    invoke-direct {p0}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->makeSourceRectHint()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 29
    invoke-direct {p0}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->makeSourceHintRectInsets()Landroid/graphics/Rect;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSourceHintRectInsets:Landroid/graphics/Rect;

    const-string v2, "persist.wm.debug.enable_pip_app_icon_overlay"

    const/4 v3, 0x0

    .line 30
    invoke-static {v2, v3}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 31
    new-instance v2, Lcom/android/wm/shell/pip/h;

    invoke-virtual/range {p15 .. p15}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 32
    invoke-direct {p0, p1}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->getIconDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    move/from16 v5, p4

    invoke-direct {v2, v3, v6, v4, v5}, Lcom/android/wm/shell/pip/h;-><init>(Landroid/content/Context;Landroid/graphics/Rect;Landroid/graphics/drawable/Drawable;I)V

    iput-object v2, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mPipContentOverlay:Lcom/android/wm/shell/pip/j;

    goto :goto_1

    .line 33
    :cond_2
    new-instance v2, Lcom/android/wm/shell/pip/i;

    invoke-virtual/range {p15 .. p15}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/android/wm/shell/pip/i;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mPipContentOverlay:Lcom/android/wm/shell/pip/j;

    .line 34
    :goto_1
    new-instance v2, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v2}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 35
    iget-object v3, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mPipContentOverlay:Lcom/android/wm/shell/pip/j;

    invoke-virtual {v3, v2, v1}, Lcom/android/wm/shell/pip/j;->a(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;)V

    goto :goto_2

    .line 36
    :cond_3
    invoke-virtual {v5, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 37
    new-instance v1, Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->left:I

    iget v5, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v4, v5

    iget v5, v3, Landroid/graphics/Rect;->top:I

    iget v6, v2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, v6

    iget v6, v2, Landroid/graphics/Rect;->right:I

    iget v7, v3, Landroid/graphics/Rect;->right:I

    sub-int/2addr v6, v7

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v2, v3

    invoke-direct {v1, v4, v5, v6, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSourceHintRectInsets:Landroid/graphics/Rect;

    .line 38
    :goto_2
    new-instance v1, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$1;

    move-object/from16 v2, p15

    invoke-direct {v1, p0, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$1;-><init>(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;Landroid/view/View;)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->addAnimatorListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 39
    new-instance v1, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$2;

    invoke-direct {v1, p0}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$2;-><init>(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->addOnUpdateListener(Lcom/honeyspace/transition/anim/RectFSpringAnim$OnUpdateListener;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;ILandroid/content/ComponentName;ILandroid/view/SurfaceControl;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Matrix;Landroid/graphics/RectF;Landroid/graphics/Rect;ILandroid/graphics/Rect;IILandroid/view/View;Landroid/view/SurfaceControl;I)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p16}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;-><init>(Landroid/content/Context;ILandroid/content/ComponentName;ILandroid/view/SurfaceControl;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Matrix;Landroid/graphics/RectF;Landroid/graphics/Rect;ILandroid/graphics/Rect;IILandroid/view/View;Landroid/view/SurfaceControl;)V

    return-void
.end method

.method public static bridge synthetic e(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mHasAnimationEnded:Z

    return p0
.end method

.method public static bridge synthetic f(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mHasAnimationEnded:Z

    return-void
.end method

.method public static bridge synthetic g(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;Landroid/graphics/RectF;F)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->onAnimationUpdate(Landroid/graphics/RectF;F)V

    return-void
.end method

.method private getIconDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 0

    new-instance p0, Landroid/graphics/drawable/ColorDrawable;

    const/4 p1, -0x1

    invoke-direct {p0, p1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    return-object p0
.end method

.method private getRotatedPosition(F)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;
    .locals 6

    sget-boolean v0, Lh5/d;->a:Z

    const/high16 v1, -0x3d4c0000    # -90.0f

    const/high16 v2, 0x42b40000    # 90.0f

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mFromRotation:I

    const/high16 v4, 0x3f800000    # 1.0f

    if-ne v0, v3, :cond_0

    sub-float/2addr v4, p1

    mul-float/2addr v1, v4

    iget-object v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mDestinationBoundsTransformed:Landroid/graphics/Rect;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget-object p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mStartBounds:Landroid/graphics/Rect;

    iget v3, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p1

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget v3, p0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, v3

    int-to-float v0, v0

    mul-float/2addr p1, v0

    int-to-float v0, v3

    add-float/2addr p1, v0

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    int-to-float p0, p0

    mul-float/2addr p0, v4

    :goto_0
    add-float/2addr p0, p1

    goto :goto_2

    :cond_0
    sub-float/2addr v4, p1

    mul-float/2addr v2, v4

    iget-object v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mDestinationBoundsTransformed:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget-object p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mStartBounds:Landroid/graphics/Rect;

    iget v3, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    mul-float/2addr v1, p1

    int-to-float v3, v3

    add-float/2addr v1, v3

    iget v3, p0, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    mul-float/2addr v3, v4

    add-float/2addr v3, v1

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget p0, p0, Landroid/graphics/Rect;->top:I

    move v1, v2

    move v2, v3

    goto :goto_1

    :cond_1
    iget v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mFromRotation:I

    if-ne v0, v3, :cond_2

    mul-float/2addr v1, p1

    iget-object v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mDestinationBoundsTransformed:Landroid/graphics/Rect;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget-object p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mStartBounds:Landroid/graphics/Rect;

    iget v3, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p1

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget p0, p0, Landroid/graphics/Rect;->top:I

    goto :goto_1

    :cond_2
    mul-float/2addr v2, p1

    iget-object v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mDestinationBoundsTransformed:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->right:I

    iget-object p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mStartBounds:Landroid/graphics/Rect;

    iget v3, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    mul-float/2addr v1, p1

    int-to-float v3, v3

    add-float/2addr v1, v3

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget p0, p0, Landroid/graphics/Rect;->top:I

    move v5, v2

    move v2, v1

    move v1, v5

    :goto_1
    sub-int/2addr v0, p0

    int-to-float v0, v0

    mul-float/2addr p1, v0

    int-to-float p0, p0

    goto :goto_0

    :goto_2
    new-instance p1, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;

    const/4 v0, 0x0

    invoke-direct {p1, v1, v2, p0, v0}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;-><init>(FFFI)V

    return-object p1
.end method

.method public static bridge synthetic h()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private makeSourceHintRectInsets()Landroid/graphics/Rect;
    .locals 6

    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSourceRectHint:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    iget-object p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    iget v3, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    iget v3, v1, Landroid/graphics/Rect;->top:I

    iget v4, p0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, v4

    iget v4, p0, Landroid/graphics/Rect;->right:I

    iget v5, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v4, v5

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p0, v1

    invoke-direct {v0, v2, v3, v4, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method private makeSourceRectHint()Landroid/graphics/Rect;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mDestinationBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mDestinationBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    mul-int/2addr v2, v0

    div-int v0, v2, v1

    :cond_0
    if-lez v1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v1

    :cond_1
    new-instance p0, Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-direct {p0, v2, v2, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method private onAnimationScale(FLandroid/view/SurfaceControl$Transaction;Landroid/graphics/Rect;)Landroid/window/PictureInPictureSurfaceTransaction;
    .locals 8

    iget v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mFromRotation:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSurfaceTransactionHelper:Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;

    iget-object v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mLeash:Landroid/view/SurfaceControl;

    iget-object p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    invoke-virtual {p1, p2, v0, p0, p3}, Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;->scale(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->getRotatedPosition(F)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSurfaceTransactionHelper:Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;

    iget-object v2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mLeash:Landroid/view/SurfaceControl;

    iget-object v3, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    invoke-static {p1}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;->a(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;)F

    move-result v5

    invoke-static {p1}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;->b(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;)F

    move-result v6

    invoke-static {p1}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;->c(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;)F

    move-result v7

    move-object v1, p2

    move-object v4, p3

    invoke-virtual/range {v0 .. v7}, Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;->scale(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;Landroid/graphics/Rect;Landroid/graphics/Rect;FFF)Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object p0

    return-object p0
.end method

.method private onAnimationScaleAndCrop(FLandroid/view/SurfaceControl$Transaction;Landroid/graphics/Rect;)Landroid/window/PictureInPictureSurfaceTransaction;
    .locals 12

    iget-object v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mInsetsEvaluator:Landroid/animation/RectEvaluator;

    iget-object v1, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSourceInsets:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSourceHintRectInsets:Landroid/graphics/Rect;

    invoke-virtual {v0, p1, v1, v2}, Landroid/animation/RectEvaluator;->evaluate(FLandroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mFromRotation:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSurfaceTransactionHelper:Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;

    iget-object v5, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mLeash:Landroid/view/SurfaceControl;

    iget-object v6, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSourceRectHint:Landroid/graphics/Rect;

    iget-object v7, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    move-object v4, p2

    move-object v8, p3

    move-object v9, v0

    move v10, p1

    invoke-virtual/range {v3 .. v10}, Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;->scaleAndCrop(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;F)Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->getRotatedPosition(F)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;

    move-result-object p1

    iget-object v3, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSurfaceTransactionHelper:Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;

    iget-object v5, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mLeash:Landroid/view/SurfaceControl;

    iget-object v6, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    invoke-static {p1}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;->a(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;)F

    move-result v9

    invoke-static {p1}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;->b(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;)F

    move-result v10

    invoke-static {p1}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;->c(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;)F

    move-result v11

    move-object v4, p2

    move-object v7, p3

    move-object v8, v0

    invoke-virtual/range {v3 .. v11}, Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;->scaleAndRotate(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;FFF)Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object p0

    return-object p0
.end method

.method private onAnimationUpdate(Landroid/view/SurfaceControl$Transaction;Landroid/graphics/RectF;F)Landroid/window/PictureInPictureSurfaceTransaction;
    .locals 1

    .line 10
    iget-object v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mCurrentBounds:Landroid/graphics/Rect;

    invoke-virtual {p2, v0}, Landroid/graphics/RectF;->round(Landroid/graphics/Rect;)V

    .line 11
    iget-object p2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mPipContentOverlay:Lcom/android/wm/shell/pip/j;

    if-eqz p2, :cond_0

    .line 12
    iget-object v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mCurrentBounds:Landroid/graphics/Rect;

    invoke-virtual {p2, p3, p1, v0}, Lcom/android/wm/shell/pip/j;->b(FLandroid/view/SurfaceControl$Transaction;Landroid/graphics/Rect;)V

    .line 13
    :cond_0
    iget-object p2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSourceHintRectInsets:Landroid/graphics/Rect;

    if-nez p2, :cond_1

    .line 14
    iget-object p2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mCurrentBounds:Landroid/graphics/Rect;

    invoke-direct {p0, p3, p1, p2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->onAnimationScale(FLandroid/view/SurfaceControl$Transaction;Landroid/graphics/Rect;)Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object p0

    goto :goto_0

    .line 15
    :cond_1
    iget-object p2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mCurrentBounds:Landroid/graphics/Rect;

    invoke-direct {p0, p3, p1, p2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->onAnimationScaleAndCrop(FLandroid/view/SurfaceControl$Transaction;Landroid/graphics/Rect;)Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private onAnimationUpdate(Landroid/graphics/RectF;F)V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mHasAnimationEnded:Z

    if-eqz v0, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-static {}, Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;->newSurfaceControlTransaction()Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    .line 3
    iget-object v1, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mHomeToWindowPositionMap:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mCurrentBoundsF:Landroid/graphics/RectF;

    invoke-virtual {v1, v2, p1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 4
    iget-object p1, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mCurrentBoundsF:Landroid/graphics/RectF;

    invoke-direct {p0, v0, p1, p2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->onAnimationUpdate(Landroid/view/SurfaceControl$Transaction;Landroid/graphics/RectF;F)Landroid/window/PictureInPictureSurfaceTransaction;

    .line 5
    iget-object p1, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mWallpaper:Landroid/view/SurfaceControl;

    if-eqz p1, :cond_1

    .line 6
    invoke-static {}, Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;->newSurfaceControlTransaction()Landroid/view/SurfaceControl$Transaction;

    move-result-object p1

    .line 7
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->onWallpaperScaleUpdate(Landroid/view/SurfaceControl$Transaction;F)Landroid/window/PictureInPictureSurfaceTransaction;

    .line 8
    invoke-virtual {v0, p1}, Landroid/view/SurfaceControl$Transaction;->merge(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;

    .line 9
    :cond_1
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    return-void
.end method

.method private onWallpaperScaleUpdate(Landroid/view/SurfaceControl$Transaction;F)Landroid/window/PictureInPictureSurfaceTransaction;
    .locals 4

    const v0, 0x3dcccccd    # 0.1f

    mul-float/2addr p2, v0

    const v0, 0x3f8ccccd    # 1.1f

    sub-float/2addr v0, p2

    iget-object p2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result p2

    int-to-float p2, p2

    mul-float/2addr p2, v0

    float-to-int p2, p2

    iget-object v1, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-static {p2, v1}, Ljava/lang/Math;->max(II)I

    move-result p2

    iget-object v1, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    float-to-int v0, v1

    iget-object v1, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-instance v1, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    invoke-direct {v1, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iget-object v2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    sub-int v2, p2, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    neg-int v2, v2

    div-int/lit8 v2, v2, 0x2

    iput v2, v1, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    sub-int v2, v0, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    neg-int v2, v2

    div-int/lit8 v2, v2, 0x2

    iput v2, v1, Landroid/graphics/Rect;->top:I

    iget v3, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr v3, p2

    iput v3, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, v0

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    iget-object p2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mSurfaceTransactionHelper:Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;

    iget-object v0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mWallpaper:Landroid/view/SurfaceControl;

    iget-object p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mAppBounds:Landroid/graphics/Rect;

    invoke-virtual {p2, p1, v0, p0, v1}, Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;->scale(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getComponentName()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mComponentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public getContentOverlay()Landroid/view/SurfaceControl;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mPipContentOverlay:Lcom/android/wm/shell/pip/j;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/android/wm/shell/pip/j;->a:Landroid/view/SurfaceControl;

    :goto_0
    return-object p0
.end method

.method public getDestinationBounds()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mDestinationBounds:Landroid/graphics/Rect;

    return-object p0
.end method

.method public getFinishTransaction()Landroid/window/PictureInPictureSurfaceTransaction;
    .locals 3

    invoke-static {}, Lcom/android/systemui/shared/pip/PipSurfaceTransactionHelper;->newSurfaceControlTransaction()Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    new-instance v1, Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mDestinationBounds:Landroid/graphics/Rect;

    invoke-direct {v1, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v0, v1, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->onAnimationUpdate(Landroid/view/SurfaceControl$Transaction;Landroid/graphics/RectF;F)Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/window/PictureInPictureSurfaceTransaction;->setShouldDisableCanAffectSystemUiFlags(Z)V

    return-object p0
.end method

.method public getTaskId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->mTaskId:I

    return p0
.end method
