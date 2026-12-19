.class public final Lcom/honeyspace/transition/PairAppsShellTransitionRunner;
.super Landroid/window/IRemoteTransition$Stub;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/PairAppsShellTransitionRunner$Companion;
    }
.end annotation


# static fields
.field static final synthetic $$delegatedProperties:[Lbn/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lbn/o;"
        }
    .end annotation
.end field

.field private static final BOTTOM:I = 0x40

.field public static final Companion:Lcom/honeyspace/transition/PairAppsShellTransitionRunner$Companion;

.field private static final LEFT:I = 0x8

.field private static final LEFT_BOTTOM:I = 0x48

.field private static final LEFT_TOP:I = 0x18

.field private static final RIGHT:I = 0x20

.field private static final RIGHT_BOTTOM:I = 0x60

.field private static final RIGHT_TOP:I = 0x30

.field private static final TOP:I = 0x10


# instance fields
.field private final contentsAnimator$delegate:Ljava/util/Map;

.field public endRunnable:Ljava/lang/Runnable;

.field private icon:Landroid/graphics/drawable/Drawable;

.field private iconSize:I

.field private rootView:Landroid/view/View;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

.field private final tag:Ljava/lang/String;

.field public targetView:Landroid/view/View;

.field private final transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

.field private final wallpaperAnimator$delegate:Ljava/util/Map;


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    const/4 v0, 0x2

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/s;

    const-class v2, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;

    const-string v3, "contentsAnimator"

    const-string v4, "getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;"

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Lkotlin/jvm/internal/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object v2, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aput-object v1, v0, v5

    new-instance v1, Lkotlin/jvm/internal/s;

    const-class v3, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;

    const-string v4, "wallpaperAnimator"

    const-string v6, "getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;"

    invoke-direct {v1, v3, v4, v6, v5}, Lkotlin/jvm/internal/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sput-object v0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->$$delegatedProperties:[Lbn/o;

    new-instance v0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->Companion:Lcom/honeyspace/transition/PairAppsShellTransitionRunner$Companion;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;Lcom/honeyspace/sdk/HoneyScreenManager;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Lcom/honeyspace/transition/anim/BaseAppTransition;",
            ">;)V"
        }
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionParams"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenMgr"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitions"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroid/window/IRemoteTransition$Stub;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    iput-object p3, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    const-string p1, "PairAppsShellTransitionRunner"

    iput-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->tag:Ljava/lang/String;

    iput-object p4, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->contentsAnimator$delegate:Ljava/util/Map;

    iput-object p4, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->wallpaperAnimator$delegate:Ljava/util/Map;

    return-void
.end method

.method public static synthetic a(Landroid/window/IRemoteTransitionFinishedCallback;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->startAnimation$lambda$0(Landroid/window/IRemoteTransitionFinishedCallback;)V

    return-void
.end method

.method public static final synthetic access$composePairAppsLaunchAnimator(Lcom/honeyspace/transition/PairAppsShellTransitionRunner;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->composePairAppsLaunchAnimator(Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;)V

    return-void
.end method

.method public static final synthetic access$getTransitionParams$p(Lcom/honeyspace/transition/PairAppsShellTransitionRunner;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    return-object p0
.end method

.method private final composePairAppsLaunchAnimator(Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;)V
    .locals 9

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/android/systemui/shared/system/RemoteAnimationTargetCompat;->wrapApps(Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Landroid/util/ArrayMap;)[Landroid/view/RemoteAnimationTarget;

    move-result-object v1

    const-string v2, "array"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v2, v1

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    new-instance v2, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$composePairAppsLaunchAnimator$lambda$2$$inlined$sortBy$1;

    invoke-direct {v2}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$composePairAppsLaunchAnimator$lambda$2$$inlined$sortBy$1;-><init>()V

    invoke-static {v1, v2}, Lnm/j;->k1([Ljava/lang/Object;Ljava/util/Comparator;)V

    :cond_0
    invoke-static {p1, v3, p2, v0}, Lcom/android/systemui/shared/system/RemoteAnimationTargetCompat;->wrapNonApps(Landroid/window/TransitionInfo;ZLandroid/view/SurfaceControl$Transaction;Landroid/util/ArrayMap;)[Landroid/view/RemoteAnimationTarget;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {p1, v3, p2, v0}, Lcom/android/systemui/shared/system/RemoteAnimationTargetCompat;->wrapNonApps(Landroid/window/TransitionInfo;ZLandroid/view/SurfaceControl$Transaction;Landroid/util/ArrayMap;)[Landroid/view/RemoteAnimationTarget;

    move-result-object p1

    new-instance v4, Landroid/animation/AnimatorSet;

    invoke-direct {v4}, Landroid/animation/AnimatorSet;-><init>()V

    new-instance v5, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$composePairAppsLaunchAnimator$1$1;

    invoke-direct {v5, p0, p2}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$composePairAppsLaunchAnimator$1$1;-><init>(Lcom/honeyspace/transition/PairAppsShellTransitionRunner;Landroid/view/SurfaceControl$Transaction;)V

    invoke-virtual {v4, v5}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-direct {p0, v1, v2, p1}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->getOpeningWindowAnimators([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)Landroid/animation/ValueAnimator;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-virtual {v4}, Landroid/animation/AnimatorSet;->start()V

    sget-object p1, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 p2, 0x2

    invoke-static {p1, v1, v3, p2, v0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->areAllTargetsTranslucent$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v3, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppLaunch:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    iget-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {p1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS()J

    move-result-wide v4

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/transition/anim/ContentsAnimator;->create$default(Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;JLandroid/animation/AnimatorSet;ILjava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    iget-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {p1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWallpaperScaleAnimEnabled()Z

    move-result p1

    if-eqz p1, :cond_3

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iget-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->rootView:Landroid/view/View;

    if-eqz p1, :cond_2

    invoke-virtual {p1, v2}, Landroid/view/View;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    invoke-direct {p0}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;

    move-result-object v1

    iget-object p0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS()J

    move-result-wide v3

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->openStart$default(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;ILjava/lang/Object;)V

    goto :goto_0

    :cond_2
    const-string p0, "rootView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_0
    return-void
.end method

.method private final getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->contentsAnimator$delegate:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/anim/ContentsAnimator;

    return-object p0
.end method

.method private final getEndRadius(F)F
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->getTargetView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/shared/system/QuickStepContract;->getWindowCornerRadius(Landroid/content/Context;)F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    iget-object v0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_RADIUS_TO()F

    move-result v0

    mul-float/2addr v0, p1

    iget-object p0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_RADIUS_STANDARD_WIDTH()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr v0, p0

    :cond_1
    return v0
.end method

.method private final getMultiValueUpdateListener([Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Landroid/graphics/Rect;Landroid/graphics/RectF;Lcom/honeyspace/transition/floating/FloatingIconView;)Lcom/honeyspace/transition/utils/MultiValueUpdateListener;
    .locals 12

    move-object v1, p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->getTargetView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    sget-object v3, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    move-object v9, p1

    invoke-virtual {v3, p1, v2, v0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getRotationChange([Landroid/view/RemoteAnimationTarget;II)I

    move-result v0

    new-instance v2, Landroid/graphics/RectF;

    move-object v6, p3

    invoke-direct {v2, p3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v3, v2, v0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->transformMatrix(Landroid/graphics/RectF;I)Landroid/graphics/Matrix;

    move-result-object v0

    move-object/from16 v7, p4

    invoke-virtual {v0, v7}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v8, v0

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->width()F

    move-result v0

    div-float v0, v8, v0

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float v2, v8, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v0, v1, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_RADIUS_FROM()F

    move-result v0

    mul-float/2addr v0, v8

    iget-object v2, v1, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v2}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_RADIUS_STANDARD_WIDTH()I

    move-result v2

    int-to-float v2, v2

    div-float v4, v0, v2

    invoke-direct {p0, v8}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->getEndRadius(F)F

    move-result v5

    new-instance v11, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$getMultiValueUpdateListener$1;

    move-object v0, v11

    move-object v1, p0

    move-object/from16 v2, p5

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$getMultiValueUpdateListener$1;-><init>(Lcom/honeyspace/transition/PairAppsShellTransitionRunner;Lcom/honeyspace/transition/floating/FloatingIconView;FFFLandroid/graphics/Rect;Landroid/graphics/RectF;F[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;)V

    return-object v11
.end method

.method private final getOpeningWindowAnimators([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)Landroid/animation/ValueAnimator;
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v9

    iget-object v1, v0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS()J

    move-result-wide v1

    invoke-virtual {v9, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    sget-object v1, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    if-eqz v8, :cond_3

    array-length v1, v8

    const/4 v10, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v10

    :goto_0
    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    sget-object v1, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x4

    const/4 v7, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getWindowTargetBounds$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IIZILjava/lang/Object;)Landroid/graphics/Rect;

    move-result-object v3

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    sget-object v11, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->getTargetView()Landroid/view/View;

    move-result-object v12

    iget-object v13, v0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->icon:Landroid/graphics/drawable/Drawable;

    iget v14, v0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->iconSize:I

    iget-object v15, v0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->rootView:Landroid/view/View;

    if-eqz v15, :cond_2

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    const/16 v20, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x200

    const/16 v23, 0x0

    move-object/from16 v19, v4

    invoke-static/range {v11 .. v23}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getFloatingIconView$default(Lcom/honeyspace/transition/floating/FloatingIconView$Companion;Landroid/view/View;Landroid/graphics/drawable/Drawable;ILandroid/view/View;Landroid/content/Intent;Landroid/os/UserHandle;ZLandroid/graphics/RectF;ZZILjava/lang/Object;)Lcom/honeyspace/transition/floating/FloatingIconView;

    move-result-object v5

    new-instance v1, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-object/from16 v2, p2

    move-object/from16 v6, p3

    invoke-direct {v1, v8, v2, v6, v10}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;-><init>([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;I)V

    new-instance v2, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-direct {v2, v5}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->addReleaseCheck(Lcom/honeyspace/transition/utils/ReleaseCheck;)V

    invoke-virtual {v9, v5}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v6, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$getOpeningWindowAnimators$1;

    invoke-direct {v6, v1}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$getOpeningWindowAnimators$1;-><init>(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)V

    invoke-virtual {v9, v6}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->getMultiValueUpdateListener([Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Landroid/graphics/Rect;Landroid/graphics/RectF;Lcom/honeyspace/transition/floating/FloatingIconView;)Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-object v9

    :cond_2
    const-string v0, "rootView"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_3
    :goto_1
    return-object v9

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->wallpaperAnimator$delegate:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;

    return-object p0
.end method

.method private static final startAnimation$lambda$0(Landroid/window/IRemoteTransitionFinishedCallback;)V
    .locals 3

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    :try_start_0
    invoke-interface {p0, v0, v0}, Landroid/window/IRemoteTransitionFinishedCallback;->onTransitionFinished(Landroid/window/WindowContainerTransaction;Landroid/view/SurfaceControl$Transaction;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to call transition finished callback: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public final getEndRunnable()Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->endRunnable:Ljava/lang/Runnable;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "endRunnable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTargetView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->targetView:Landroid/view/View;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "targetView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public mergeAnimation(Landroid/os/IBinder;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Landroid/os/IBinder;Landroid/window/IRemoteTransitionFinishedCallback;)V
    .locals 0

    const-string p1, "mergeAnimation"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final setEndRunnable(Ljava/lang/Runnable;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->endRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public final setInfo(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V
    .locals 1

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->setTargetView(Landroid/view/View;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getIconSize()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->iconSize:I

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    const-string v0, "info.targetView.rootView"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->rootView:Landroid/view/View;

    return-void
.end method

.method public final setTargetView(Landroid/view/View;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->targetView:Landroid/view/View;

    return-void
.end method

.method public startAnimation(Landroid/os/IBinder;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Landroid/window/IRemoteTransitionFinishedCallback;)V
    .locals 7

    new-instance p1, Lcom/honeyspace/transition/a;

    const/4 v0, 0x0

    invoke-direct {p1, p4, v0}, Lcom/honeyspace/transition/a;-><init>(Landroid/window/IRemoteTransitionFinishedCallback;I)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->setEndRunnable(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;

    const/4 p1, 0x0

    invoke-direct {v4, p0, p2, p3, p1}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;-><init>(Lcom/honeyspace/transition/PairAppsShellTransitionRunner;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
