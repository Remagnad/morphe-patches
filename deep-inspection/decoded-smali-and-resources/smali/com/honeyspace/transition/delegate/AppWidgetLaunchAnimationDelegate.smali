.class public final Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$Companion;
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

.field public static final Companion:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$Companion;

.field private static final WALLPAPER_KEY_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;


# instance fields
.field private animSet:Landroid/animation/AnimatorSet;

.field private appWindowAnimator:Landroid/animation/ValueAnimator;

.field private cancelAnimator:Landroid/animation/AnimatorSet;

.field private cancelRunnable:Ljava/lang/Runnable;

.field private final contentsAnimator$delegate:Ljava/util/Map;

.field private endCallback:Lcom/honeyspace/transition/utils/RunnableList;

.field private final id$delegate:Lxm/d;

.field private rootView:Landroid/view/View;

.field private final screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

.field private final tag:Ljava/lang/String;

.field private target:Landroid/view/View;

.field private taskStartParams:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Integer;",
            "Lmm/f;",
            ">;"
        }
    .end annotation
.end field

.field private final transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

.field private final wallpaperAnimator$delegate:Ljava/util/Map;

.field private widgetEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x3

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/s;

    const-class v2, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    const-string v3, "contentsAnimator"

    const-string v4, "getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;"

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Lkotlin/jvm/internal/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object v3, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aput-object v1, v0, v5

    new-instance v1, Lkotlin/jvm/internal/s;

    const-string v3, "wallpaperAnimator"

    const-string v4, "getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;"

    invoke-direct {v1, v2, v3, v4, v5}, Lkotlin/jvm/internal/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v3, 0x1

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/m;

    const-string v3, "id"

    const-string v4, "getId()I"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/m;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sput-object v0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    new-instance v0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->Companion:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$Companion;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e6147ae    # 0.22f

    const/high16 v2, 0x3e800000    # 0.25f

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->WALLPAPER_KEY_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            "Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Lcom/honeyspace/transition/anim/BaseAppTransition;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "screenMgr"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "transitionParams"

    invoke-static {p3, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "transitions"

    invoke-static {p4, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p3, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    const-string p1, "AppWidgetLaunchAnimationDelegate"

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->tag:Ljava/lang/String;

    iput-object p4, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->contentsAnimator$delegate:Ljava/util/Map;

    iput-object p4, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->wallpaperAnimator$delegate:Ljava/util/Map;

    new-instance p1, Lxm/a;

    invoke-direct {p1}, Lxm/a;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->id$delegate:Lxm/d;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;JJ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->prepareCancelRunnable$lambda$2(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;JJ)V

    return-void
.end method

.method public static final synthetic access$getAnimSet$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Landroid/animation/AnimatorSet;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    return-object p0
.end method

.method public static final synthetic access$getAppWindowAnimator$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Landroid/animation/ValueAnimator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method public static final synthetic access$getTarget$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->target:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    return-object p0
.end method

.method public static synthetic b(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;JJ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->prepareCancelRunnable$lambda$2$lambda$1(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;JJ)V

    return-void
.end method

.method public static synthetic c(Lbn/f;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->onAnimationStart$lambda$0(Lbn/f;)V

    return-void
.end method

.method private final composeWidgetLaunchAnimator(Landroid/animation/AnimatorSet;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)V
    .locals 14

    move-object v0, p0

    move-object/from16 v1, p2

    sget-object v2, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v2, v1, v3, v4, v5}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->areAllTargetsTranslucent$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IILjava/lang/Object;)Z

    move-result v2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    invoke-direct {p0, v1, v3, v4, v2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->getOpeningWindowAnimators([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Z)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    const-string v3, "appWindowAnimator"

    if-eqz v1, :cond_4

    move-object v4, p1

    invoke-virtual {p1, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    if-nez v2, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;

    move-result-object v6

    iget-object v7, v0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v8, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppLaunch:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    iget-object v1, v0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide v9

    const/4 v11, 0x0

    const/16 v12, 0x8

    const/4 v13, 0x0

    invoke-static/range {v6 .. v13}, Lcom/honeyspace/transition/anim/ContentsAnimator;->create$default(Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;JLandroid/animation/AnimatorSet;ILjava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_0

    :cond_0
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_1
    :goto_0
    iget-object v1, v0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWallpaperScaleAnimEnabled()Z

    move-result v1

    if-eqz v1, :cond_3

    if-nez v2, :cond_3

    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, v0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->rootView:Landroid/view/View;

    if-eqz v1, :cond_2

    invoke-virtual {v1, v7}, Landroid/view/View;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;

    move-result-object v6

    iget-object v1, v0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_ANIM_DURATION_MS()J

    move-result-wide v8

    const/4 v10, 0x0

    const/4 v11, 0x4

    const/4 v12, 0x0

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->openStart$default(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;ILjava/lang/Object;)V

    goto :goto_1

    :cond_2
    const-string v0, "rootView"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->prepareCancelRunnable()V

    return-void

    :cond_4
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method

.method private final getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->contentsAnimator$delegate:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/anim/ContentsAnimator;

    return-object p0
.end method

.method private final getId()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->id$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Lxm/c;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final getOpeningWindowAnimators([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Z)Landroid/animation/ValueAnimator;
    .locals 16

    move-object/from16 v11, p0

    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9}, Landroid/graphics/Rect;-><init>()V

    new-instance v10, Landroid/graphics/Matrix;

    invoke-direct {v10}, Landroid/graphics/Matrix;-><init>()V

    const/4 v2, 0x0

    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getWindowTargetBounds$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IIZILjava/lang/Object;)Landroid/graphics/Rect;

    move-result-object v12

    new-instance v13, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    const/4 v0, 0x0

    move-object/from16 v14, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-direct {v13, v14, v1, v2, v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;-><init>([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;I)V

    invoke-virtual {v13}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getFirstAppTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/transition/floating/FloatingWidgetView;->Companion:Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;

    iget-object v2, v11, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->target:Landroid/view/View;

    const-string v3, "target"

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->getDefaultBackgroundColor(Landroid/content/Context;Landroid/view/RemoteAnimationTarget;)I

    move-result v7

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->getWidgetEnterFinalRadius()F

    move-result v15

    iget-object v2, v11, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->target:Landroid/view/View;

    if-eqz v2, :cond_1

    iget-object v3, v11, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->rootView:Landroid/view/View;

    if-eqz v3, :cond_0

    new-instance v4, Landroid/util/Size;

    invoke-virtual {v12}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {v12}, Landroid/graphics/Rect;->height()I

    move-result v5

    invoke-direct {v4, v0, v5}, Landroid/util/Size;-><init>(II)V

    move-object v0, v1

    move-object v1, v2

    move-object v2, v8

    move v5, v15

    move/from16 v6, p4

    invoke-virtual/range {v0 .. v7}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->getFloatingWidgetView(Landroid/view/View;Landroid/graphics/RectF;Landroid/view/View;Landroid/util/Size;FZI)Lcom/honeyspace/transition/floating/FloatingWidgetView;

    move-result-object v7

    new-instance v6, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-direct {v6, v7}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    invoke-virtual {v13, v6}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->addReleaseCheck(Lcom/honeyspace/transition/utils/ReleaseCheck;)V

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v5

    iget-object v1, v11, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WIDGET_ANIM_DURATION_MS()J

    move-result-wide v1

    invoke-virtual {v5, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    sget-object v1, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v5, v7}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v1, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$1;

    invoke-direct {v1, v11, v13}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$1;-><init>(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)V

    invoke-virtual {v5, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v1, Landroidx/activity/b;

    const/16 v2, 0x19

    invoke-direct {v1, v2, v0}, Landroidx/activity/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v7, v1}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->setFastFinishRunnable(Ljava/lang/Runnable;)V

    new-instance v13, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;

    move-object v0, v13

    move-object v1, v8

    move-object/from16 v2, p0

    move v3, v15

    move-object v4, v12

    move-object v12, v5

    move-object v5, v9

    move-object v15, v6

    move-object v6, v10

    move-object v9, v7

    move/from16 v7, p4

    move-object/from16 v8, p1

    move-object v10, v15

    invoke-direct/range {v0 .. v10}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$3;-><init>(Landroid/graphics/RectF;Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;FLandroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Matrix;Z[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/floating/FloatingWidgetView;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;)V

    iput-object v13, v11, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->widgetEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    invoke-virtual {v12, v13}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-object v12

    :cond_0
    const-string v0, "rootView"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_1
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->wallpaperAnimator$delegate:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;

    return-object p0
.end method

.method private final getWidgetEnterFinalRadius()F
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->target:Landroid/view/View;

    const/4 v1, 0x0

    const-string v2, "target"

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/shared/system/QuickStepContract;->getWindowCornerRadius(Landroid/content/Context;)F

    move-result v0

    const/4 v3, 0x0

    cmpg-float v3, v0, v3

    if-nez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_OPEN_WINDOW_RADIUS_TO()F

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->target:Landroid/view/View;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p0

    goto :goto_1

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_1
    return v0

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private static final onAnimationStart$lambda$0(Lbn/f;)V
    .locals 0

    check-cast p0, Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final playCancelAnimation(J)V
    .locals 12

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    const-string v1, "appWindowAnimator"

    const/4 v2, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->pause()V

    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->widgetEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    const-string v0, "widgetEnterUpdateListener"

    if-eqz v3, :cond_5

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    move-wide v4, p1

    invoke-static/range {v3 .. v8}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->onCancel$default(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;JZILjava/lang/Object;)V

    new-instance v3, Landroid/animation/AnimatorSet;

    invoke-direct {v3}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v3, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->cancelAnimator:Landroid/animation/AnimatorSet;

    const/4 v3, 0x2

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->getInterpolator()Landroid/animation/TimeInterpolator;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->widgetEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    if-eqz v1, :cond_3

    invoke-virtual {v3, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$playCancelAnimation$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$playCancelAnimation$1;-><init>(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)V

    invoke-virtual {v3, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->cancelAnimator:Landroid/animation/AnimatorSet;

    const-string v1, "cancelAnimator"

    if-eqz v0, :cond_2

    invoke-virtual {v0, v3}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;

    move-result-object v4

    iget-object v5, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v6, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppClose:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    const/4 v9, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-wide v7, p1

    invoke-static/range {v4 .. v11}, Lcom/honeyspace/transition/anim/ContentsAnimator;->create$default(Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;JLandroid/animation/AnimatorSet;ILjava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->rootView:Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v5}, Landroid/view/View;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;

    move-result-object v4

    sget-object v8, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->WALLPAPER_KEY_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;

    const/4 v9, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-wide v6, p1

    invoke-static/range {v4 .. v11}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->closeStart$default(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;ZILjava/lang/Object;)V

    new-instance p1, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$playCancelAnimation$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$playCancelAnimation$2;-><init>(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)V

    invoke-virtual {v3, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->cancelAnimator:Landroid/animation/AnimatorSet;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    const-string p0, "rootView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_6
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final prepareCancelRunnable()V
    .locals 11

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->getTotalDuration()J

    move-result-wide v0

    const/4 v2, 0x2

    int-to-long v2, v2

    div-long v6, v0, v2

    div-long v8, v6, v2

    new-instance v0, Lcom/honeyspace/transition/delegate/c;

    const/4 v10, 0x0

    move-object v4, v0

    move-object v5, p0

    invoke-direct/range {v4 .. v10}, Lcom/honeyspace/transition/delegate/c;-><init>(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;JJI)V

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->cancelRunnable:Ljava/lang/Runnable;

    return-void

    :cond_0
    const-string p0, "animSet"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private static final prepareCancelRunnable$lambda$2(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;JJ)V
    .locals 13

    move-object v1, p0

    move-wide v7, p1

    move-wide/from16 v4, p3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    const/4 v2, 0x0

    const-string v3, "animSet"

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->getCurrentPlayTime()J

    move-result-wide v9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "Run cancelRunnable - elapsed:"

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ", min:"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ", additional:"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-wide/16 v11, 0x0

    cmp-long v0, v9, v11

    if-eqz v0, :cond_3

    iget-object v0, v1, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    add-long v2, v9, v4

    cmp-long v0, v2, v7

    if-gez v0, :cond_1

    new-instance v11, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v11, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v12, Lcom/honeyspace/transition/delegate/c;

    const/4 v6, 0x1

    move-object v0, v12

    move-object v1, p0

    move-wide v2, p1

    move-wide/from16 v4, p3

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/delegate/c;-><init>(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;JJI)V

    sub-long v0, v7, v9

    invoke-virtual {v11, v12, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    invoke-direct {p0, v2, v3}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->playCancelAnimation(J)V

    return-void

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    :goto_0
    return-void

    :cond_4
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method private static final prepareCancelRunnable$lambda$2$lambda$1(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;JJ)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    add-long/2addr p1, p3

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->playCancelAnimation(J)V

    return-void
.end method

.method private final setId(I)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->id$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p0, v1, p1}, Lxm/d;->setValue(Ljava/lang/Object;Lbn/o;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->destroy(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
.end method

.method public endAnimation()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    const-string v0, "endAnimation return by anim is not initialized"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "endAnimation"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->end()V

    return-void

    :cond_1
    const-string p0, "animSet"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    const-string p0, "appWindowAnimator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public getComponentName()Landroid/content/ComponentName;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getComponentName(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)Landroid/content/ComponentName;

    move-result-object p0

    return-object p0
.end method

.method public getCornerRadius()F
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getCornerRadius(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)F

    move-result p0

    return p0
.end method

.method public getCurrentRect()Landroid/graphics/RectF;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getCurrentRect(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentShellAnimator(Ljava/util/Map;)Landroid/animation/AnimatorSet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/animation/AnimatorSet;"
        }
    .end annotation

    .line 1
    invoke-static {p0, p1}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getCurrentShellAnimator(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Ljava/util/Map;)Landroid/animation/AnimatorSet;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentShellAnimator([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZ)Landroid/animation/AnimatorSet;
    .locals 0

    .line 2
    invoke-static/range {p0 .. p8}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getCurrentShellAnimator(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZ)Landroid/animation/AnimatorSet;

    move-result-object p0

    return-object p0
.end method

.method public getLaunchId()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getLaunchId(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)I

    move-result p0

    return p0
.end method

.method public getPipTransaction()Landroid/window/PictureInPictureSurfaceTransaction;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getPipTransaction(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object p0

    return-object p0
.end method

.method public getProgress()Lmm/f;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lmm/f;"
        }
    .end annotation

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getProgress(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)Lmm/f;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public onAnimationCancelled()V
    .locals 1

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->onAnimationCancelled(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/RunnableList;->executeAllAndDestroy()V

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->endAnimation()V

    return-void
.end method

.method public bridge synthetic onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V
    .locals 0

    .line 1
    check-cast p5, Lcom/honeyspace/transition/anim/AnimationResult;

    invoke-virtual/range {p0 .. p5}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V

    return-void
.end method

.method public onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V
    .locals 7

    const-string p1, "onAnimationStart"

    .line 2
    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    .line 4
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->composeWidgetLaunchAnimator(Landroid/animation/AnimatorSet;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)V

    .line 5
    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    .line 6
    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    const-string p1, "animSet"

    const/4 p2, 0x0

    if-eqz v1, :cond_6

    .line 7
    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_LAUNCH_FROM_WIDGET:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    .line 8
    iget-object v3, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->rootView:Landroid/view/View;

    if-eqz v3, :cond_5

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    .line 9
    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/performance/JankWrapper;->addCujInstrumentation$default(Lcom/honeyspace/common/performance/JankWrapper;Landroid/animation/Animator;Lcom/honeyspace/common/performance/JankWrapper$CUJ;Landroid/view/View;Ljava/lang/String;ILjava/lang/Object;)V

    if-eqz p5, :cond_4

    .line 10
    iget-object p3, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    if-eqz p3, :cond_3

    .line 11
    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->target:Landroid/view/View;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 12
    iget-object p4, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    if-nez p4, :cond_0

    move-object p4, p2

    goto :goto_0

    :cond_0
    new-instance p4, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$onAnimationStart$1;

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-direct {p4, p0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$onAnimationStart$1;-><init>(Ljava/lang/Object;)V

    :goto_0
    if-eqz p4, :cond_1

    new-instance p2, Lcom/honeyspace/transition/delegate/b;

    const/4 p0, 0x1

    invoke-direct {p2, p4, p0}, Lcom/honeyspace/transition/delegate/b;-><init>(Lkotlin/jvm/internal/j;I)V

    :cond_1
    const/4 p0, 0x0

    .line 13
    invoke-virtual {p5, p3, p1, p2, p0}, Lcom/honeyspace/transition/anim/AnimationResult;->setAnimation(Landroid/animation/AnimatorSet;Landroid/content/Context;Ljava/lang/Runnable;Z)V

    goto :goto_1

    :cond_2
    const-string p0, "target"

    .line 14
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p2

    .line 15
    :cond_3
    invoke-static {p1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p2

    :cond_4
    :goto_1
    return-void

    :cond_5
    const-string p0, "rootView"

    .line 16
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p2

    .line 17
    :cond_6
    invoke-static {p1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p2
.end method

.method public playAppEnterCancelRunnable()V
    .locals 2

    const-string v0, "playAppEnterCancelRunnable"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->cancelRunnable:Ljava/lang/Runnable;

    if-eqz p0, :cond_0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    const-string p0, "cancelRunnable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public playTransferCallback()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->playTransferCallback(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
.end method

.method public setCancelAnimationDelegate(Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->setCancelAnimationDelegate(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;)V

    return-void
.end method

.method public setInfo(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/transition/ShellTransition$Info;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Integer;",
            "Lmm/f;",
            ">;",
            "Lcom/honeyspace/transition/utils/RunnableList;",
            ")V"
        }
    .end annotation

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->setId(I)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->target:Landroid/view/View;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    const-string v0, "info.targetView.rootView"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->rootView:Landroid/view/View;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->taskStartParams:Ljava/util/LinkedHashMap;

    iput-object p3, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    return-void
.end method
