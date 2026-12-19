.class public final Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$Companion;,
        Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;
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

.field private static final APP_GESTURE_CLOSE_HOME_ENTER_SCALE_DURATION_MS:J = 0x1f4L

.field private static final BOTTOM:I = 0x40

.field public static final Companion:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$Companion;

.field private static final DEFAULT_TARGET_HIDE_PROGRESS:F = 0.85f

.field private static final DELIMITER_USER_ID:Ljava/lang/String; = ":"

.field private static final LEFT:I = 0x8

.field private static final LEFT_BOTTOM:I = 0x48

.field private static final LEFT_TOP:I = 0x18

.field private static final PAIR_APPS_SPLIT:Ljava/lang/String; = ";"

.field private static final PORT_TO_SEASCAPE:I = 0x1

.field private static final RIGHT:I = 0x20

.field private static final RIGHT_BOTTOM:I = 0x60

.field private static final RIGHT_TOP:I = 0x30

.field private static final TOP:I = 0x10

.field private static final WALLPAPER_KEY_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;

.field private static final WALLPAPER_SCALE_DURATION_MS:J = 0x4b0L

.field private static final WALLPAPER_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;


# instance fields
.field private final contentsAnimator$delegate:Ljava/util/Map;

.field private final context:Landroid/content/Context;

.field private floatingWidgetViewFinishRunnable:Ljava/lang/Runnable;

.field private intent:Landroid/content/Intent;

.field private rootView:Landroid/view/View;

.field private final screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

.field private springAnim:Lcom/honeyspace/transition/anim/RectFSpringAnim;

.field private final tag:Ljava/lang/String;

.field private targetView:Landroid/view/View;

.field private final transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

.field private useBitmapDrawable:Z

.field private useSpringAnim:Z

.field private user:Landroid/os/UserHandle;

.field private final wallpaperAnimator$delegate:Ljava/util/Map;

.field private final widgetConfigInfoHolder:Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    const/4 v0, 0x2

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/s;

    const-string v2, "contentsAnimator"

    const-string v3, "getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;"

    const-class v4, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    const/4 v5, 0x0

    invoke-direct {v1, v4, v2, v3, v5}, Lkotlin/jvm/internal/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object v2, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aput-object v1, v0, v5

    new-instance v1, Lkotlin/jvm/internal/s;

    const-string v3, "wallpaperAnimator"

    const-string v6, "getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;"

    invoke-direct {v1, v4, v3, v6, v5}, Lkotlin/jvm/internal/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sput-object v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    new-instance v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->Companion:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$Companion;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e99999a    # 0.3f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->WALLPAPER_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e6147ae    # 0.22f

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-direct {v0, v1, v4, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->WALLPAPER_KEY_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            "Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;",
            "Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Lcom/honeyspace/transition/anim/BaseAppTransition;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenMgr"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionParams"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "widgetConfigInfoHolder"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitions"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    iput-object p4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->widgetConfigInfoHolder:Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    const-string p1, "AppCloseAnimationDelegate"

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->tag:Ljava/lang/String;

    iput-object p5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->contentsAnimator$delegate:Ljava/util/Map;

    iput-object p5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->wallpaperAnimator$delegate:Ljava/util/Map;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/transition/floating/FloatingWidgetView;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createWidgetCloseMultiValueAnimation$lambda$30(Lcom/honeyspace/transition/floating/FloatingWidgetView;)V

    return-void
.end method

.method public static final synthetic access$createMatrix(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;[Landroid/view/RemoteAnimationTarget;Landroid/view/View;)Lmm/f;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createMatrix([Landroid/view/RemoteAnimationTarget;Landroid/view/View;)Lmm/f;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getFloatingWidgetViewFinishRunnable$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->floatingWidgetViewFinishRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method public static final synthetic access$getStartRadius(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;F)F
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getStartRadius(Landroid/view/View;F)F

    move-result p0

    return p0
.end method

.method public static final synthetic access$getTargetView$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->targetView:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    return-object p0
.end method

.method public static final synthetic access$setFloatingWidgetViewFinishRunnable$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->floatingWidgetViewFinishRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public static final synthetic access$setSpringAnim$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Lcom/honeyspace/transition/anim/RectFSpringAnim;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->springAnim:Lcom/honeyspace/transition/anim/RectFSpringAnim;

    return-void
.end method

.method public static final synthetic access$setTargetView$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->targetView:Landroid/view/View;

    return-void
.end method

.method private final createClosingWindowAnimator(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;)Landroid/animation/ValueAnimator;
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->targetView:Landroid/view/View;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFloatingIconViewEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getFallbackClosingWindowAnimators(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Z)Landroid/animation/ValueAnimator;

    move-result-object v0

    goto :goto_0

    :cond_0
    instance-of v1, v0, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    if-eqz v1, :cond_1

    invoke-direct {p0, p1, p2, v0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createIconCloseMultiValueAnimation(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;Landroid/view/View;)Landroid/animation/ValueAnimator;

    move-result-object v0

    goto :goto_0

    :cond_1
    instance-of v1, v0, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;

    if-eqz v1, :cond_2

    invoke-direct {p0, p1, p2, v0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createWidgetCloseMultiValueAnimation(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;Landroid/view/View;)Landroid/animation/ValueAnimator;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    const/16 v7, 0x10

    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getFallbackClosingWindowAnimators$default(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;ZILjava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_4

    :cond_3
    const/4 v6, 0x0

    const/16 v7, 0x10

    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getFallbackClosingWindowAnimators$default(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;ZILjava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v0

    :cond_4
    new-instance p1, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createClosingWindowAnimator$2$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createClosingWindowAnimator$2$1;-><init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)V

    invoke-virtual {v0, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v0
.end method

.method public static synthetic createClosingWindowAnimator$default(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;ILjava/lang/Object;)Landroid/animation/ValueAnimator;
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createClosingWindowAnimator(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;)Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0
.end method

.method private final createClosingWindowSpringAnimator(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZ)Lcom/honeyspace/transition/anim/RectFSpringAnim;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->targetView:Landroid/view/View;

    instance-of v0, v0, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2, p4}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createWidgetCloseAnimation(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;)Lcom/honeyspace/transition/anim/RectFSpringAnim;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-direct/range {p0 .. p7}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createIconCloseAnimations(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZ)Lcom/honeyspace/transition/anim/RectFSpringAnim;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private final createIconCloseAnimations(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZ)Lcom/honeyspace/transition/anim/RectFSpringAnim;
    .locals 16

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    move v7, v0

    goto :goto_0

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    move v7, v1

    goto :goto_0

    :cond_1
    move v7, v2

    :goto_0
    if-nez p4, :cond_2

    sget-object v4, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    move-object/from16 v0, p2

    invoke-virtual {v4, v0, v1, v7}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getRotationChange([Landroid/view/RemoteAnimationTarget;II)I

    move-result v6

    const/4 v8, 0x0

    const/16 v9, 0x8

    const/4 v10, 0x0

    move-object/from16 v5, p2

    invoke-static/range {v4 .. v10}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getWindowTargetBounds$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IIZILjava/lang/Object;)Landroid/graphics/Rect;

    move-result-object v3

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    move-object v12, v4

    goto :goto_1

    :cond_2
    move-object/from16 v0, p2

    move-object/from16 v12, p4

    :goto_1
    if-nez p5, :cond_3

    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-direct {v3, v2, v2, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    move-object v13, v4

    goto :goto_2

    :cond_3
    move-object/from16 v13, p5

    :goto_2
    move-object/from16 v3, p0

    if-nez p7, :cond_5

    iget-object v4, v3, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->targetView:Landroid/view/View;

    if-nez v4, :cond_4

    goto :goto_3

    :cond_4
    move v15, v2

    goto :goto_4

    :cond_5
    :goto_3
    move v15, v1

    :goto_4
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move/from16 v14, p6

    invoke-direct/range {v8 .. v15}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createIconClosingWindowAnimators(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZ)Lcom/honeyspace/transition/anim/RectFSpringAnim;

    move-result-object v0

    return-object v0
.end method

.method private final createIconCloseMultiValueAnimation(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;Landroid/view/View;)Landroid/animation/ValueAnimator;
    .locals 25

    move-object/from16 v11, p0

    move-object/from16 v8, p2

    const-string v0, "createIconCloseMultiValueAnimation"

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p3 .. p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0

    const/4 v7, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    move v9, v0

    goto :goto_0

    :cond_0
    move v9, v7

    :goto_0
    sget-object v10, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v12, 0x1

    invoke-virtual {v10, v8, v12, v9}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getRotationChange([Landroid/view/RemoteAnimationTarget;II)I

    move-result v13

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v6, 0x0

    move-object v0, v10

    move-object/from16 v1, p2

    move v2, v13

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getWindowTargetBounds$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IIZILjava/lang/Object;)Landroid/graphics/Rect;

    move-result-object v0

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {v10, v8, v7, v0, v1}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->areAllTargetsTranslucent$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IILjava/lang/Object;)Z

    move-result v3

    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7}, Landroid/graphics/RectF;-><init>()V

    sget-object v14, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    const/16 v16, 0x0

    move-object/from16 v4, p3

    check-cast v4, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    invoke-interface {v4}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->iconSize()I

    move-result v17

    iget-object v4, v11, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->intent:Landroid/content/Intent;

    if-eqz v4, :cond_2

    iget-object v5, v11, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->user:Landroid/os/UserHandle;

    if-eqz v5, :cond_1

    xor-int/lit8 v21, v3, 0x1

    const/16 v23, 0x0

    iget-boolean v1, v11, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->useBitmapDrawable:Z

    move-object/from16 v15, p3

    move-object/from16 v18, p1

    move-object/from16 v19, v4

    move-object/from16 v20, v5

    move-object/from16 v22, v7

    move/from16 v24, v1

    invoke-virtual/range {v14 .. v24}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getFloatingIconView(Landroid/view/View;Landroid/graphics/drawable/Drawable;ILandroid/view/View;Landroid/content/Intent;Landroid/os/UserHandle;ZLandroid/graphics/RectF;ZZ)Lcom/honeyspace/transition/floating/FloatingIconView;

    move-result-object v6

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v7}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-virtual {v10, v2, v13}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->transformMatrix(Landroid/graphics/RectF;I)Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    new-instance v10, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    move-object/from16 v3, p1

    invoke-direct {v10, v3}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v12

    iget-object v0, v11, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_SCALE_DURATION_MS()J

    move-result-wide v0

    invoke-virtual {v12, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v12, v6}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v14, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;

    move-object v0, v14

    move-object/from16 v1, p0

    move v5, v9

    move-object/from16 v8, p2

    move v9, v13

    invoke-direct/range {v0 .. v10}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1;-><init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/graphics/RectF;Landroid/view/View;Landroid/graphics/RectF;ILcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/RectF;[Landroid/view/RemoteAnimationTarget;ILcom/honeyspace/transition/utils/SurfaceTransactionApplier;)V

    invoke-virtual {v12, v14}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$1$1;

    invoke-direct {v0, v11}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$1$1;-><init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)V

    invoke-virtual {v12, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v12

    :cond_1
    const-string v0, "user"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    const-string v0, "intent"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final createIconClosingWindowAnimators(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZ)Lcom/honeyspace/transition/anim/RectFSpringAnim;
    .locals 19

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v0, p4

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iget-object v9, v6, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->targetView:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v9, :cond_2

    sget-object v8, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    const/4 v10, 0x0

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.transition.AnimatableIconView"

    invoke-static {v9, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v9

    check-cast v2, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    invoke-interface {v2}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->iconSize()I

    move-result v11

    iget-object v13, v6, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->intent:Landroid/content/Intent;

    if-eqz v13, :cond_1

    iget-object v14, v6, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->user:Landroid/os/UserHandle;

    if-eqz v14, :cond_0

    const/4 v15, 0x1

    const/16 v17, 0x0

    iget-boolean v2, v6, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->useBitmapDrawable:Z

    move-object/from16 v12, p1

    move-object/from16 v16, v5

    move/from16 v18, v2

    invoke-virtual/range {v8 .. v18}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getFloatingIconView(Landroid/view/View;Landroid/graphics/drawable/Drawable;ILandroid/view/View;Landroid/content/Intent;Landroid/os/UserHandle;ZLandroid/graphics/RectF;ZZ)Lcom/honeyspace/transition/floating/FloatingIconView;

    move-result-object v2

    move-object/from16 v8, p1

    goto :goto_0

    :cond_0
    const-string v0, "user"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    const-string v0, "intent"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    sget-object v2, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    move-object/from16 v8, p1

    invoke-virtual {v2, v8, v5}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getFakeFloatingView(Landroid/view/View;Landroid/graphics/RectF;)Lcom/honeyspace/transition/floating/FloatingIconView;

    move-result-object v2

    :goto_0
    move-object v10, v2

    invoke-virtual {v10}, Lcom/honeyspace/transition/floating/FloatingIconView;->isSuspended()Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    goto :goto_1

    :cond_3
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_1
    move v11, v2

    iget-object v2, v6, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->targetView:Landroid/view/View;

    if-nez v2, :cond_4

    move-object v2, v8

    :cond_4
    invoke-direct {v6, v7, v2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createMatrix([Landroid/view/RemoteAnimationTarget;Landroid/view/View;)Lmm/f;

    move-result-object v2

    invoke-virtual {v2}, Lmm/f;->a()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Matrix;

    invoke-virtual {v2}, Lmm/f;->b()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroid/graphics/Matrix;

    invoke-virtual {v3, v5}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    if-eqz v7, :cond_8

    invoke-static/range {p2 .. p2}, Lnm/j;->g1([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/RemoteAnimationTarget;

    if-eqz v2, :cond_8

    iget-object v4, v2, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    const-string v12, "it.localBounds"

    invoke-static {v4, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v12, Landroid/graphics/RectF;

    invoke-direct {v12, v4}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-static {v12, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    if-eqz p7, :cond_5

    goto :goto_2

    :cond_5
    const/4 v4, 0x0

    goto :goto_3

    :cond_6
    :goto_2
    const/4 v4, 0x1

    :goto_3
    if-eqz v4, :cond_7

    move-object v1, v2

    :cond_7
    if-eqz v1, :cond_8

    sget-object v1, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    invoke-virtual {v1, v0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->reset(Landroid/graphics/RectF;)V

    :cond_8
    new-instance v12, Lcom/honeyspace/transition/anim/RectFSpringAnim;

    new-instance v1, Lcom/honeyspace/transition/anim/RectFSpringAnim$DefaultSpringConfig;

    iget-object v2, v6, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->context:Landroid/content/Context;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-direct {v1, v2, v0, v5, v4}, Lcom/honeyspace/transition/anim/RectFSpringAnim$DefaultSpringConfig;-><init>(Landroid/content/Context;Landroid/graphics/RectF;Landroid/graphics/RectF;I)V

    invoke-direct {v12, v1}, Lcom/honeyspace/transition/anim/RectFSpringAnim;-><init>(Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;)V

    invoke-virtual {v12, v10}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->addAnimatorListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v13, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;

    move-object v0, v13

    move-object/from16 v1, p0

    move-object v2, v10

    move-object v4, v5

    move-object v14, v5

    move-object v5, v12

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;-><init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/Matrix;Landroid/graphics/RectF;Lcom/honeyspace/transition/anim/RectFSpringAnim;)V

    invoke-virtual {v12, v13}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->addAnimatorListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v13, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;

    move-object v0, v13

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v14

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v11}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;-><init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZLandroid/graphics/Matrix;Lcom/honeyspace/transition/floating/FloatingIconView;F)V

    invoke-virtual {v12, v13}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->addOnUpdateListener(Lcom/honeyspace/transition/anim/RectFSpringAnim$OnUpdateListener;)V

    return-object v12
.end method

.method private final createMatrix([Landroid/view/RemoteAnimationTarget;Landroid/view/View;)Lmm/f;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/view/RemoteAnimationTarget;",
            "Landroid/view/View;",
            ")",
            "Lmm/f;"
        }
    .end annotation

    sget-object v7, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v0, 0x1

    invoke-direct {p0, p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->rotation(Landroid/view/View;)I

    move-result p0

    invoke-virtual {v7, p1, v0, p0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getRotationChange([Landroid/view/RemoteAnimationTarget;II)I

    move-result p0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v6, 0x0

    move-object v0, v7

    move-object v1, p1

    move v2, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getWindowTargetBounds$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IIZILjava/lang/Object;)Landroid/graphics/Rect;

    move-result-object p1

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v7, p2, p0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->transformMatrix(Landroid/graphics/RectF;I)Landroid/graphics/Matrix;

    move-result-object p0

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    new-instance p2, Lmm/f;

    invoke-direct {p2, p0, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p2
.end method

.method private final createWidgetCloseAnimation(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;)Lcom/honeyspace/transition/anim/RectFSpringAnim;
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->clearAppTransition()V

    if-nez p3, :cond_0

    sget-object v1, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getWindowTargetBounds$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IIZILjava/lang/Object;)Landroid/graphics/Rect;

    move-result-object p3

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    move-object p3, v0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/shared/system/QuickStepContract;->getWindowCornerRadius(Landroid/content/Context;)F

    move-result v0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createWidgetClosingWindowAnimators(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;F)Lcom/honeyspace/transition/anim/RectFSpringAnim;

    move-result-object p0

    return-object p0
.end method

.method private final createWidgetCloseMultiValueAnimation(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;Landroid/view/View;)Landroid/animation/ValueAnimator;
    .locals 20

    move-object/from16 v11, p0

    move-object/from16 v8, p2

    const-string v0, "createWidgetCloseMultiValueAnimation"

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v11, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->clearAppTransition()V

    invoke-virtual/range {p3 .. p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0

    const/4 v7, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v7

    :goto_0
    sget-object v1, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v9, 0x1

    invoke-virtual {v1, v8, v9, v0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getRotationChange([Landroid/view/RemoteAnimationTarget;II)I

    move-result v10

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v6, 0x0

    move-object v0, v1

    move-object/from16 v1, p2

    move v2, v10

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getWindowTargetBounds$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IIZILjava/lang/Object;)Landroid/graphics/Rect;

    move-result-object v0

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    move-object/from16 v0, p3

    invoke-direct {v11, v0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getWidgetStartRadius(Landroid/view/View;)F

    move-result v3

    const/4 v1, 0x0

    if-eqz v8, :cond_4

    array-length v2, v8

    move v4, v7

    :goto_1
    if-ge v4, v2, :cond_3

    aget-object v6, v8, v4

    iget v12, v6, Landroid/view/RemoteAnimationTarget;->mode:I

    if-ne v12, v9, :cond_1

    move v12, v9

    goto :goto_2

    :cond_1
    move v12, v7

    :goto_2
    if-eqz v12, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    move-object v6, v1

    :goto_3
    if-eqz v6, :cond_4

    iget-boolean v7, v6, Landroid/view/RemoteAnimationTarget;->isTranslucent:Z

    move-object v1, v6

    :cond_4
    move/from16 v18, v7

    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7}, Landroid/graphics/RectF;-><init>()V

    sget-object v12, Lcom/honeyspace/transition/floating/FloatingWidgetView;->Companion:Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;

    new-instance v2, Landroid/util/Size;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v6

    float-to-int v6, v6

    invoke-direct {v2, v4, v6}, Landroid/util/Size;-><init>(II)V

    invoke-virtual/range {p3 .. p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v12, v4, v1}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->getDefaultBackgroundColor(Landroid/content/Context;Landroid/view/RemoteAnimationTarget;)I

    move-result v19

    move-object/from16 v13, p3

    move-object v14, v7

    move-object/from16 v15, p1

    move-object/from16 v16, v2

    move/from16 v17, v3

    invoke-virtual/range {v12 .. v19}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->getFloatingWidgetView(Landroid/view/View;Landroid/graphics/RectF;Landroid/view/View;Landroid/util/Size;FZI)Lcom/honeyspace/transition/floating/FloatingWidgetView;

    move-result-object v6

    new-instance v0, Landroidx/activity/b;

    const/16 v1, 0x18

    invoke-direct {v0, v1, v6}, Landroidx/activity/b;-><init>(ILjava/lang/Object;)V

    iput-object v0, v11, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->floatingWidgetViewFinishRunnable:Ljava/lang/Runnable;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v7}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    invoke-virtual {v0, v5, v10}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->transformMatrix(Landroid/graphics/RectF;I)Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    invoke-virtual {v6}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->getInitialCornerRadius()F

    move-result v4

    new-instance v12, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    move-object/from16 v0, p1

    invoke-direct {v12, v0}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v13

    iget-object v0, v11, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWIDGET_CLOSE_WIDGET_ANIM_DURATION_MS()J

    move-result-wide v14

    invoke-virtual {v13, v14, v15}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v13, v6}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v14, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;

    move-object v0, v14

    move-object/from16 v2, p0

    move-object/from16 v8, p2

    move v9, v10

    move-object v10, v12

    invoke-direct/range {v0 .. v10}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1;-><init>(Landroid/graphics/RectF;Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;FFLandroid/graphics/RectF;Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/graphics/RectF;[Landroid/view/RemoteAnimationTarget;ILcom/honeyspace/transition/utils/SurfaceTransactionApplier;)V

    invoke-virtual {v13, v14}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$2$1;

    invoke-direct {v0, v11}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$2$1;-><init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)V

    invoke-virtual {v13, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v13

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static final createWidgetCloseMultiValueAnimation$lambda$30(Lcom/honeyspace/transition/floating/FloatingWidgetView;)V
    .locals 1

    const-string v0, "$floatingView"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fastFinish()V

    return-void
.end method

.method private final createWidgetClosingWindowAnimators(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;F)Lcom/honeyspace/transition/anim/RectFSpringAnim;
    .locals 23

    move-object/from16 v6, p0

    move-object/from16 v14, p2

    move-object/from16 v0, p3

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    sget-object v7, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0xc

    const/4 v13, 0x0

    move-object/from16 v8, p2

    invoke-static/range {v7 .. v13}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getWindowTargetBounds$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IIZILjava/lang/Object;)Landroid/graphics/Rect;

    move-result-object v1

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    const/4 v1, 0x0

    const/4 v3, 0x0

    if-eqz v14, :cond_3

    array-length v4, v14

    move v7, v3

    :goto_0
    if-ge v7, v4, :cond_2

    aget-object v8, v14, v7

    iget v9, v8, Landroid/view/RemoteAnimationTarget;->mode:I

    const/4 v10, 0x1

    if-ne v9, v10, :cond_0

    goto :goto_1

    :cond_0
    move v10, v3

    :goto_1
    if-eqz v10, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    move-object v8, v1

    :goto_2
    if-eqz v8, :cond_3

    iget-boolean v3, v8, Landroid/view/RemoteAnimationTarget;->isTranslucent:Z

    goto :goto_3

    :cond_3
    move-object v8, v1

    :goto_3
    move v7, v3

    iget-object v3, v6, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->targetView:Landroid/view/View;

    if-nez v3, :cond_4

    move-object/from16 v3, p1

    :cond_4
    sget-object v15, Lcom/honeyspace/transition/floating/FloatingWidgetView;->Companion:Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;

    new-instance v4, Landroid/util/Size;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v9

    float-to-int v9, v9

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    float-to-int v2, v2

    invoke-direct {v4, v9, v2}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v15, v2, v8}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->getDefaultBackgroundColor(Landroid/content/Context;Landroid/view/RemoteAnimationTarget;)I

    move-result v22

    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move-object/from16 v18, p1

    move-object/from16 v19, v4

    move/from16 v20, p4

    move/from16 v21, v7

    invoke-virtual/range {v15 .. v22}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->getFloatingWidgetView(Landroid/view/View;Landroid/graphics/RectF;Landroid/view/View;Landroid/util/Size;FZI)Lcom/honeyspace/transition/floating/FloatingWidgetView;

    move-result-object v8

    invoke-direct {v6, v14, v3}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createMatrix([Landroid/view/RemoteAnimationTarget;Landroid/view/View;)Lmm/f;

    move-result-object v2

    invoke-virtual {v2}, Lmm/f;->a()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Matrix;

    invoke-virtual {v2}, Lmm/f;->b()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroid/graphics/Matrix;

    invoke-virtual {v3, v5}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    if-eqz v14, :cond_6

    invoke-static/range {p2 .. p2}, Lnm/j;->g1([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/RemoteAnimationTarget;

    if-eqz v2, :cond_6

    iget-object v4, v2, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    const-string v10, "it.localBounds"

    invoke-static {v4, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10, v4}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-static {v10, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    move-object v1, v2

    :cond_5
    if-eqz v1, :cond_6

    sget-object v1, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    invoke-virtual {v1, v0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->reset(Landroid/graphics/RectF;)V

    :cond_6
    new-instance v10, Lcom/honeyspace/transition/anim/RectFSpringAnim;

    new-instance v1, Lcom/honeyspace/transition/anim/RectFSpringAnim$DefaultSpringConfig;

    iget-object v2, v6, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->context:Landroid/content/Context;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-direct {v1, v2, v0, v5, v4}, Lcom/honeyspace/transition/anim/RectFSpringAnim$DefaultSpringConfig;-><init>(Landroid/content/Context;Landroid/graphics/RectF;Landroid/graphics/RectF;I)V

    invoke-direct {v10, v1}, Lcom/honeyspace/transition/anim/RectFSpringAnim;-><init>(Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;)V

    invoke-virtual {v10, v8}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->addAnimatorListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v11, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1;

    move-object v0, v11

    move-object v1, v8

    move-object v2, v3

    move-object v3, v5

    move-object/from16 v4, p0

    move-object v12, v5

    move-object v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1;-><init>(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/graphics/Matrix;Landroid/graphics/RectF;Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Lcom/honeyspace/transition/anim/RectFSpringAnim;)V

    invoke-virtual {v10, v11}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->addAnimatorListener(Landroid/animation/Animator$AnimatorListener;)V

    if-eqz v7, :cond_7

    const/4 v0, 0x0

    goto :goto_4

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_4
    move v11, v0

    invoke-virtual {v8}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->getInitialCornerRadius()F

    move-result v13

    new-instance v15, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v4, v12

    move/from16 v5, p4

    move-object v6, v9

    move-object v7, v8

    move v8, v11

    move v9, v13

    invoke-direct/range {v0 .. v9}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;-><init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/Matrix;Lcom/honeyspace/transition/floating/FloatingWidgetView;FF)V

    invoke-virtual {v10, v15}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->addOnUpdateListener(Lcom/honeyspace/transition/anim/RectFSpringAnim$OnUpdateListener;)V

    return-object v10
.end method

.method private final findMultiTargetValue(Ljava/util/List;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/view/RemoteAnimationTarget;",
            ">;)",
            "Lcom/honeyspace/sdk/transition/CloseTarget$Value;"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$findMultiTargetValue$$inlined$sortedBy$1;

    invoke-direct {v1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$findMultiTargetValue$$inlined$sortedBy$1;-><init>()V

    invoke-static {p1, v1}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "user"

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/RemoteAnimationTarget;

    iget-object v4, v1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    invoke-static {v4}, Lcom/android/systemui/shared/launcher/TaskInfoCompat;->getUserHandle(Landroid/app/ActivityManager$RunningTaskInfo;)Landroid/os/UserHandle;

    move-result-object v4

    const-string v5, "getUserHandle(target.taskInfo)"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->user:Landroid/os/UserHandle;

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getTargetPackageName(Landroid/view/RemoteAnimationTarget;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->user:Landroid/os/UserHandle;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v1, v0

    goto :goto_0

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_2
    move-object v1, v3

    :goto_0
    if-nez v1, :cond_0

    return-object v3

    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "findMultiTargetValue - "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    new-instance v1, Lcom/honeyspace/sdk/transition/CloseTarget$Key;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "packageNameList.toString()"

    invoke-static {v0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->user:Landroid/os/UserHandle;

    if-eqz p0, :cond_4

    const/4 v2, 0x1

    const/high16 v3, -0x80000000

    invoke-direct {v1, v3, v0, p0, v2}, Lcom/honeyspace/sdk/transition/CloseTarget$Key;-><init>(ILjava/lang/String;Landroid/os/UserHandle;Z)V

    invoke-interface {p1, v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->findCloseAnimationTarget(Lcom/honeyspace/sdk/transition/CloseTarget$Key;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    move-result-object p0

    return-object p0

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method private final findTargetValue(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 7

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getTargetPackageName(Landroid/view/RemoteAnimationTarget;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object v0, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->launchCookies:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_1
    iget-object v0, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->launchCookies:Ljava/util/ArrayList;

    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/high16 v3, -0x80000000

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;

    sget-object v4, Lcom/honeyspace/transition/utils/ObjectWrapper;->Companion:Lcom/honeyspace/transition/utils/ObjectWrapper$Companion;

    invoke-virtual {v4, v1}, Lcom/honeyspace/transition/utils/ObjectWrapper$Companion;->unwrap(Landroid/os/IBinder;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    :cond_3
    move v0, v3

    :goto_1
    if-ne v0, v3, :cond_4

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->widgetConfigInfoHolder:Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->widgetConfigInfoHolder:Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->getViewId()I

    move-result v0

    :cond_4
    move v1, v0

    iget-object p1, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    invoke-static {p1}, Lcom/android/systemui/shared/launcher/TaskInfoCompat;->getUserHandle(Landroid/app/ActivityManager$RunningTaskInfo;)Landroid/os/UserHandle;

    move-result-object v3

    const-string p1, "getUserHandle(runningTaskTarget.taskInfo)"

    invoke-static {v3, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->user:Landroid/os/UserHandle;

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    new-instance p1, Lcom/honeyspace/sdk/transition/CloseTarget$Key;

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/sdk/transition/CloseTarget$Key;-><init>(ILjava/lang/String;Landroid/os/UserHandle;ZILkotlin/jvm/internal/f;)V

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneyScreenManager;->findCloseAnimationTarget(Lcom/honeyspace/sdk/transition/CloseTarget$Key;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    move-result-object p0

    return-object p0
.end method

.method private final findTargetView([Landroid/view/RemoteAnimationTarget;)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isSearchable()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getTargetValue([Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    iput-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->targetView:Landroid/view/View;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->intent:Landroid/content/Intent;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    goto :goto_1

    :cond_1
    const-string p0, "intent"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    :goto_1
    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->isTargetShortcut()Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->useBitmapDrawable:Z

    :cond_3
    return-void
.end method

.method private final getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->contentsAnimator$delegate:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/anim/ContentsAnimator;

    return-object p0
.end method

.method private final getFallbackClosingUpdateListener(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Z)Lcom/honeyspace/transition/utils/MultiValueUpdateListener;
    .locals 12

    move-object v0, p1

    sget-object v1, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getWindowTargetBounds$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IIZILjava/lang/Object;)Landroid/graphics/Rect;

    move-result-object v1

    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    :goto_1
    move v7, v1

    goto :goto_3

    :cond_1
    if-eqz p4, :cond_2

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v1

    goto :goto_2

    :cond_2
    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v1

    :goto_2
    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v1, v2

    goto :goto_1

    :goto_3
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Float;->min(FF)F

    move-result v1

    move-object v3, p0

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getStartRadius(Landroid/view/View;F)F

    move-result v9

    new-instance v11, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-direct {v11, p1}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    new-instance v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;

    move-object v2, v0

    move/from16 v4, p5

    move-object v5, p2

    move-object v10, p3

    invoke-direct/range {v2 .. v11}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getFallbackClosingUpdateListener$1;-><init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Z[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Matrix;FLandroid/graphics/RectF;F[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;)V

    return-object v0
.end method

.method private final getFallbackClosingWindowAnimators(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Z)Landroid/animation/ValueAnimator;
    .locals 3

    const-string v0, "getFallbackClosingWindowAnimators"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_APP_EXIT_SCALE_DURATION_MS()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    if-eqz p2, :cond_0

    invoke-direct/range {p0 .. p5}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getFallbackClosingUpdateListener(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Z)Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :cond_0
    return-object v0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static synthetic getFallbackClosingWindowAnimators$default(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;ZILjava/lang/Object;)Landroid/animation/ValueAnimator;
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getFallbackClosingWindowAnimators(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Z)Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0
.end method

.method private final getStartRadius(Landroid/view/View;F)F
    .locals 0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/systemui/shared/system/QuickStepContract;->getWindowCornerRadius(Landroid/content/Context;)F

    move-result p1

    float-to-int p1, p1

    if-nez p1, :cond_0

    const/high16 p1, 0x42dc0000    # 110.0f

    mul-float/2addr p2, p1

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_RADIUS_STANDARD_WIDTH()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p2, p0

    goto :goto_0

    :cond_0
    int-to-float p2, p1

    :goto_0
    return p2
.end method

.method private final getTargetPackageName(Landroid/view/RemoteAnimationTarget;)Ljava/lang/String;
    .locals 7

    iget-object v0, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v0, 0x4

    new-array v2, v0, [Landroid/content/ComponentName;

    iget-object v3, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v3, v3, Landroid/app/ActivityManager$RunningTaskInfo;->baseActivity:Landroid/content/ComponentName;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget-object v3, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v3, v3, Landroid/app/ActivityManager$RunningTaskInfo;->origActivity:Landroid/content/ComponentName;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    iget-object v3, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v3, v3, Landroid/app/ActivityManager$RunningTaskInfo;->realActivity:Landroid/content/ComponentName;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    iget-object p1, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object p1, p1, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    const/4 v3, 0x3

    aput-object p1, v2, v3

    move p1, v4

    :goto_0
    if-ge p1, v0, :cond_3

    aget-object v3, v2, p1

    if-eqz v3, :cond_1

    move v6, v5

    goto :goto_1

    :cond_1
    move v6, v4

    :goto_1
    if-eqz v6, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    move-object v3, v1

    :goto_2
    if-nez v3, :cond_4

    return-object v1

    :cond_4
    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v2, 0x10200000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    const-string v2, "Intent(Intent.ACTION_MAI\u2026tComponent(componentName)"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->intent:Landroid/content/Intent;

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->rootView:Landroid/view/View;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_5
    move-object p0, v1

    :goto_3
    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    goto :goto_4

    :cond_6
    move-object v1, p1

    :goto_4
    return-object v1
.end method

.method private final getTargetValue([Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 8

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x1

    if-ge v4, v2, :cond_2

    aget-object v6, p1, v4

    iget v7, v6, Landroid/view/RemoteAnimationTarget;->mode:I

    if-ne v7, v5, :cond_0

    goto :goto_1

    :cond_0
    move v5, v3

    :goto_1
    if-eqz v5, :cond_1

    invoke-interface {v1, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v5

    if-eqz p1, :cond_4

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    if-ne p1, v5, :cond_3

    invoke-static {v1}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/RemoteAnimationTarget;

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->findTargetValue(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    move-result-object v0

    goto :goto_2

    :cond_3
    iget-boolean p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->useSpringAnim:Z

    if-eqz p1, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->isPhoneType()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->findMultiTargetValue(Ljava/util/List;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    move-result-object v0

    :cond_4
    :goto_2
    return-object v0
.end method

.method private final getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->wallpaperAnimator$delegate:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;

    return-object p0
.end method

.method private final getWidgetStartRadius(Landroid/view/View;)F
    .locals 0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/shared/system/QuickStepContract;->getWindowCornerRadius(Landroid/content/Context;)F

    move-result p0

    return p0
.end method

.method private final isPhoneType()Z
    .locals 1

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final rotation(Landroid/view/View;)I
    .locals 0

    invoke-virtual {p1}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public destroy()V
    .locals 1

    const-string v0, "destroy"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->rootView:Landroid/view/View;

    return-void
.end method

.method public endAnimation()V
    .locals 1

    const-string v0, "endAnimation"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->springAnim:Lcom/honeyspace/transition/anim/RectFSpringAnim;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->end()V

    :cond_0
    return-void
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
    .locals 21

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p3

    move/from16 v0, p7

    .line 2
    iput-boolean v0, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->useSpringAnim:Z

    .line 3
    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->findTargetView([Landroid/view/RemoteAnimationTarget;)V

    .line 4
    iget-boolean v0, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->useSpringAnim:Z

    iget-object v1, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->targetView:Landroid/view/View;

    .line 5
    iget-object v2, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->rootView:Landroid/view/View;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getCurrentShellAnimator : useSpringAnim-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", target-"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", root-"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6
    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 7
    iget-object v0, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->widgetConfigInfoHolder:Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->clear()V

    .line 8
    new-instance v11, Landroid/animation/AnimatorSet;

    invoke-direct {v11}, Landroid/animation/AnimatorSet;-><init>()V

    .line 9
    iget-object v12, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->rootView:Landroid/view/View;

    if-eqz v12, :cond_5

    .line 10
    iget-boolean v0, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->useSpringAnim:Z

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object/from16 v0, p0

    move-object v1, v12

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p8

    .line 11
    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createClosingWindowSpringAnimator(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZ)Lcom/honeyspace/transition/anim/RectFSpringAnim;

    move-result-object v0

    .line 12
    iput-object v0, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->springAnim:Lcom/honeyspace/transition/anim/RectFSpringAnim;

    .line 13
    iget-object v1, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 14
    sget v2, Lcom/honeyspace/transition/R$dimen;->unlock_staggered_velocity_dp_per_s:I

    .line 15
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    .line 16
    new-instance v2, Landroid/graphics/PointF;

    const/4 v3, 0x0

    neg-float v1, v1

    invoke-direct {v2, v3, v1}, Landroid/graphics/PointF;-><init>(FF)V

    const-string v1, "spring onAnimationStart"

    .line 17
    invoke-static {v8, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 18
    iget-object v1, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->context:Landroid/content/Context;

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->start(Landroid/content/Context;Landroid/graphics/PointF;)V

    .line 19
    new-instance v1, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$1$1$1$1;

    invoke-direct {v1, v8, v11}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$1$1$1$1;-><init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/animation/AnimatorSet;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->addAnimatorListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 20
    new-instance v1, Landroid/animation/ValueAnimator;

    invoke-direct {v1}, Landroid/animation/ValueAnimator;-><init>()V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {v11, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 21
    new-instance v1, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$lambda$5$$inlined$doOnCancel$1;

    invoke-direct {v1, v0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$lambda$5$$inlined$doOnCancel$1;-><init>(Lcom/honeyspace/transition/anim/RectFSpringAnim;)V

    .line 22
    invoke-virtual {v11, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_0

    :cond_0
    move-object/from16 v0, p4

    .line 23
    invoke-direct {v8, v12, v9, v10, v0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createClosingWindowAnimator(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 24
    invoke-virtual {v11}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "child animation - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 25
    :goto_0
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;

    move-result-object v1

    .line 26
    iget-object v2, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    .line 27
    sget-object v3, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppClose:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    .line 28
    iget-boolean v0, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->useSpringAnim:Z

    if-eqz v0, :cond_1

    const-wide/16 v4, 0x1f4

    goto :goto_1

    .line 29
    :cond_1
    iget-object v0, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_HOME_ENTER_SCALE_DURATION_MS()J

    move-result-wide v4

    :goto_1
    move-object v6, v11

    .line 30
    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/transition/anim/ContentsAnimator;->create(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;JLandroid/animation/AnimatorSet;)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 31
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 32
    iget-object v0, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWallpaperScaleAnimEnabled()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 33
    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v1, 0x1

    invoke-virtual {v0, v9, v1}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->areAllTargetsTranslucent([Landroid/view/RemoteAnimationTarget;I)Z

    move-result v0

    if-nez v0, :cond_4

    .line 34
    new-instance v14, Landroid/graphics/Rect;

    invoke-direct {v14}, Landroid/graphics/Rect;-><init>()V

    .line 35
    invoke-virtual {v12, v14}, Landroid/view/View;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    .line 36
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;

    move-result-object v13

    .line 37
    iget-boolean v0, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->useSpringAnim:Z

    if-eqz v0, :cond_2

    const-wide/16 v0, 0x4b0

    goto :goto_2

    .line 38
    :cond_2
    iget-object v0, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_CLOSE_WALLPAPER_ENTER_SCALE_DURATION_MS()J

    move-result-wide v0

    :goto_2
    move-wide v15, v0

    .line 39
    iget-boolean v0, v8, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->useSpringAnim:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->WALLPAPER_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;

    goto :goto_3

    .line 40
    :cond_3
    sget-object v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->WALLPAPER_KEY_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;

    :goto_3
    move-object/from16 v17, v0

    const/16 v18, 0x0

    const/16 v19, 0x8

    const/16 v20, 0x0

    .line 41
    invoke-static/range {v13 .. v20}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->closeStart$default(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;ZILjava/lang/Object;)V

    .line 42
    :cond_4
    new-instance v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;

    move-object/from16 v1, p2

    invoke-direct {v0, v8, v9, v1, v10}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)V

    .line 43
    invoke-virtual {v11, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :cond_5
    return-object v11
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

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public onAnimationCancelled()V
    .locals 1

    const-string v0, "onAnimationCancelled"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->onAnimationCancelled(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
.end method

.method public bridge synthetic onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V
    .locals 0

    .line 1
    check-cast p5, Lcom/honeyspace/transition/anim/AnimationResult;

    invoke-virtual/range {p0 .. p5}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V

    return-void
.end method

.method public onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V
    .locals 13

    move-object v11, p0

    move-object/from16 v12, p5

    const-string v0, "onAnimationStart"

    .line 2
    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0xb8

    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    .line 3
    invoke-static/range {v0 .. v10}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getCurrentShellAnimator$default(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZILjava/lang/Object;)Landroid/animation/AnimatorSet;

    move-result-object v0

    .line 4
    iget-object v1, v11, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->rootView:Landroid/view/View;

    if-eqz v1, :cond_0

    .line 5
    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    .line 6
    sget-object v3, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_CLOSE_TO_HOME:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const-string v4, "systemkey"

    .line 7
    invoke-virtual {v2, v0, v3, v1, v4}, Lcom/honeyspace/common/performance/JankWrapper;->addCujInstrumentation(Landroid/animation/Animator;Lcom/honeyspace/common/performance/JankWrapper$CUJ;Landroid/view/View;Ljava/lang/String;)V

    :cond_0
    if-eqz v12, :cond_1

    .line 8
    iget-object v1, v11, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->context:Landroid/content/Context;

    .line 9
    invoke-virtual {v12, v0, v1}, Lcom/honeyspace/transition/anim/AnimationResult;->setAnimation(Landroid/animation/AnimatorSet;Landroid/content/Context;)V

    :cond_1
    return-void
.end method

.method public playAppEnterCancelRunnable()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->playAppEnterCancelRunnable(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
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
    .locals 0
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

    const-string p2, "info"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->rootView:Landroid/view/View;

    return-void
.end method
