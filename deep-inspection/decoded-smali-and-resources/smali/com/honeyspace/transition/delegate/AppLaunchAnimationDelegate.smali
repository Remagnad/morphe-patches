.class public final Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$Companion;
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

.field private static final APP_LAUNCH_PERFORMANCE_PRE_SCALED_DIFF_RATIO:F = 0.01f

.field private static final AVOID_ANTI_ALIAS_WHITE_BORDER:F = 1.0f

.field public static final Companion:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$Companion;

.field private static final FOLDER:Ljava/lang/String; = "FOLDER"

.field private static final HOME:Ljava/lang/String; = "HOME"

.field private static final WALLPAPER_KEY_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;


# instance fields
.field private animSet:Landroid/animation/AnimatorSet;

.field private appEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

.field private appWindowAnimator:Landroid/animation/ValueAnimator;

.field private cancelAnimationDelegate:Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;

.field private cancelAnimator:Landroid/animation/AnimatorSet;

.field private cancelRunnable:Ljava/lang/Runnable;

.field private final contentsAnimator$delegate:Ljava/util/Map;

.field private final context:Landroid/content/Context;

.field private endCallback:Lcom/honeyspace/transition/utils/RunnableList;

.field private icon:Landroid/graphics/drawable/Drawable;

.field private iconSize:I

.field private final id$delegate:Lxm/d;

.field private intent:Landroid/content/Intent;

.field private openState:Ljava/lang/String;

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

.field private user:Landroid/os/UserHandle;

.field private final wallpaperAnimator$delegate:Ljava/util/Map;


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x3

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/s;

    const-class v2, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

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

    sput-object v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    new-instance v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->Companion:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$Companion;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e6147ae    # 0.22f

    const/high16 v2, 0x3e800000    # 0.25f

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->WALLPAPER_KEY_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;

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

    const-string v0, "screenMgr"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionParams"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitions"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    const-string p1, "AppLaunchAnimationDelegate"

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->tag:Ljava/lang/String;

    iput-object p4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->contentsAnimator$delegate:Ljava/util/Map;

    iput-object p4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->wallpaperAnimator$delegate:Ljava/util/Map;

    new-instance p1, Lxm/a;

    invoke-direct {p1}, Lxm/a;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->id$delegate:Lxm/d;

    return-void
.end method

.method public static synthetic a(Landroid/animation/AnimatorSet;Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;JJ)V
    .locals 6

    move-object v0, p1

    move-object v1, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->prepareCancelRunnable$lambda$2$lambda$1(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Landroid/animation/AnimatorSet;JJ)V

    return-void
.end method

.method public static final synthetic access$getAppEnterUpdateListener$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/utils/MultiValueUpdateListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    return-object p0
.end method

.method public static final synthetic access$getAppTargetsByGesture(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)[Landroid/view/RemoteAnimationTarget;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->getAppTargetsByGesture()[Landroid/view/RemoteAnimationTarget;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getAppWindowAnimator$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Landroid/animation/ValueAnimator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method public static final synthetic access$getCancelAnimationDelegate$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->cancelAnimationDelegate:Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;

    return-object p0
.end method

.method public static final synthetic access$getRootView$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->rootView:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getTarget$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->target:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getTransitionParams$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    return-object p0
.end method

.method public static final synthetic access$getWallpaperTargetsByGesture(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)[Landroid/view/RemoteAnimationTarget;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->getWallpaperTargetsByGesture()[Landroid/view/RemoteAnimationTarget;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic b(Landroid/animation/AnimatorSet;Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;JJ)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->prepareCancelRunnable$lambda$2(Landroid/animation/AnimatorSet;Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;JJ)V

    return-void
.end method

.method public static synthetic c(Lbn/f;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->onAnimationStart$lambda$0(Lbn/f;)V

    return-void
.end method

.method private final composeIconLaunchAnimator(Landroid/animation/AnimatorSet;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Z)V
    .locals 14

    move-object v0, p0

    move-object/from16 v1, p2

    const-string v2, "composeIconLaunchAnimator"

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v2, v1, v3, v4, v5}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->areAllTargetsTranslucent$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IILjava/lang/Object;)Z

    move-result v2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    invoke-direct {p0, v1, v3, v4, v2}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->getOpeningWindowAnimators([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Z)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_3

    move-object v3, p1

    invoke-virtual {p1, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    if-eqz p5, :cond_0

    if-nez v2, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;

    move-result-object v6

    iget-object v7, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v8, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppLaunch:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    iget-object v1, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS()J

    move-result-wide v9

    const/4 v11, 0x0

    const/16 v12, 0x8

    const/4 v13, 0x0

    invoke-static/range {v6 .. v13}, Lcom/honeyspace/transition/anim/ContentsAnimator;->create$default(Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;JLandroid/animation/AnimatorSet;ILjava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    :cond_0
    iget-object v1, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getWallpaperScaleAnimEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    if-nez v2, :cond_2

    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->rootView:Landroid/view/View;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v7}, Landroid/view/View;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;

    move-result-object v6

    iget-object v1, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS()J

    move-result-wide v8

    const/4 v10, 0x0

    const/4 v11, 0x4

    const/4 v12, 0x0

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->openStart$default(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;ILjava/lang/Object;)V

    goto :goto_0

    :cond_1
    const-string v0, "rootView"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_2
    :goto_0
    invoke-direct {p0, p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->prepareCancelRunnable(Landroid/animation/AnimatorSet;)V

    return-void

    :cond_3
    const-string v0, "appWindowAnimator"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method

.method private final getAppTargetsByGesture()[Landroid/view/RemoteAnimationTarget;
    .locals 32

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    const-string v3, "appEnterUpdateListener"

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->getAppTargets()[Landroid/view/RemoteAnimationTarget;

    move-result-object v1

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    array-length v5, v1

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v5, :cond_2

    aget-object v8, v1, v7

    new-instance v15, Landroid/view/RemoteAnimationTarget;

    iget v10, v8, Landroid/view/RemoteAnimationTarget;->taskId:I

    iget v9, v8, Landroid/view/RemoteAnimationTarget;->mode:I

    if-nez v9, :cond_0

    const/4 v9, 0x1

    move v11, v9

    goto :goto_1

    :cond_0
    const/4 v11, 0x0

    :goto_1
    iget-object v12, v8, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    iget-boolean v13, v8, Landroid/view/RemoteAnimationTarget;->isTranslucent:Z

    iget-object v14, v8, Landroid/view/RemoteAnimationTarget;->clipRect:Landroid/graphics/Rect;

    iget-object v9, v8, Landroid/view/RemoteAnimationTarget;->contentInsets:Landroid/graphics/Rect;

    iget v6, v8, Landroid/view/RemoteAnimationTarget;->prefixOrderIndex:I

    iget-object v2, v8, Landroid/view/RemoteAnimationTarget;->position:Landroid/graphics/Point;

    move-object/from16 v27, v1

    iget-object v1, v8, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    move/from16 v28, v5

    iget-object v5, v8, Landroid/view/RemoteAnimationTarget;->screenSpaceBounds:Landroid/graphics/Rect;

    move-object/from16 v29, v3

    iget-object v3, v8, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    move/from16 v30, v7

    iget-boolean v7, v8, Landroid/view/RemoteAnimationTarget;->isNotInRecents:Z

    move-object/from16 v31, v4

    iget-object v4, v8, Landroid/view/RemoteAnimationTarget;->startLeash:Landroid/view/SurfaceControl;

    move-object/from16 v16, v9

    iget-object v9, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    if-eqz v9, :cond_1

    invoke-virtual {v9}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->getCurrentRect()Landroid/graphics/RectF;

    move-result-object v9

    new-instance v0, Landroid/graphics/Rect;

    move-object/from16 v23, v0

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v9, v0}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    iget-object v0, v8, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    move-object/from16 v24, v0

    iget-boolean v0, v8, Landroid/view/RemoteAnimationTarget;->allowEnterPip:Z

    move/from16 v25, v0

    iget v0, v8, Landroid/view/RemoteAnimationTarget;->windowType:I

    move/from16 v26, v0

    move-object/from16 v0, v16

    move-object v9, v15

    move-object v8, v15

    move-object v15, v0

    move/from16 v16, v6

    move-object/from16 v17, v2

    move-object/from16 v18, v1

    move-object/from16 v19, v5

    move-object/from16 v20, v3

    move/from16 v21, v7

    move-object/from16 v22, v4

    invoke-direct/range {v9 .. v26}, Landroid/view/RemoteAnimationTarget;-><init>(IILandroid/view/SurfaceControl;ZLandroid/graphics/Rect;Landroid/graphics/Rect;ILandroid/graphics/Point;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/app/WindowConfiguration;ZLandroid/view/SurfaceControl;Landroid/graphics/Rect;Landroid/app/ActivityManager$RunningTaskInfo;ZI)V

    move-object/from16 v0, v31

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v30, 0x1

    move-object v4, v0

    move-object/from16 v1, v27

    move/from16 v5, v28

    move-object/from16 v3, v29

    move-object/from16 v0, p0

    goto :goto_0

    :cond_1
    invoke-static/range {v29 .. v29}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_2
    move-object v0, v4

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Landroid/view/RemoteAnimationTarget;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    const-string v1, "appTargets.toArray(arrayOfNulls(appTargets.size))"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, [Landroid/view/RemoteAnimationTarget;

    return-object v0

    :cond_3
    move-object/from16 v29, v3

    const/4 v0, 0x0

    invoke-static/range {v29 .. v29}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method private final getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->contentsAnimator$delegate:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/anim/ContentsAnimator;

    return-object p0
.end method

.method private final getCurrentState()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOpenFolderMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "FOLDER"

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private final getEndRadius(F)F
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->target:Landroid/view/View;

    if-eqz v0, :cond_2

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

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_RADIUS_TO()F

    move-result v0

    mul-float/2addr v0, p1

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_RADIUS_STANDARD_WIDTH()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr v0, p0

    :cond_1
    return v0

    :cond_2
    const-string p0, "target"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getId()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->id$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Lxm/c;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final getMultiValueUpdateListener([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Landroid/graphics/Rect;Landroid/graphics/RectF;Lcom/honeyspace/transition/floating/FloatingIconView;Z)Lcom/honeyspace/transition/utils/MultiValueUpdateListener;
    .locals 14

    move-object v1, p0

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v8, v0

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/RectF;->width()F

    move-result v0

    div-float v0, v8, v0

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float v2, v8, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v0, v1, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_RADIUS_FROM()F

    move-result v0

    mul-float/2addr v0, v8

    iget-object v2, v1, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v2}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_RADIUS_STANDARD_WIDTH()I

    move-result v2

    int-to-float v2, v2

    div-float v4, v0, v2

    invoke-direct {p0, v8}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->getEndRadius(F)F

    move-result v5

    new-instance v13, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;

    move-object v0, v13

    move-object/from16 v2, p6

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object v9, p1

    move-object/from16 v10, p3

    move/from16 v11, p7

    move-object/from16 v12, p2

    invoke-direct/range {v0 .. v12}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getMultiValueUpdateListener$1;-><init>(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Lcom/honeyspace/transition/floating/FloatingIconView;FFFLandroid/graphics/Rect;Landroid/graphics/RectF;F[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Z[Landroid/view/RemoteAnimationTarget;)V

    return-object v13
.end method

.method private final getOpeningWindowAnimators([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Z)Landroid/animation/ValueAnimator;
    .locals 22

    move-object/from16 v8, p0

    move-object/from16 v7, p1

    const/4 v2, 0x0

    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getWindowTargetBounds$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IIZILjava/lang/Object;)Landroid/graphics/Rect;

    move-result-object v4

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    sget-object v9, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    iget-object v10, v8, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->target:Landroid/view/View;

    const/4 v0, 0x0

    if-eqz v10, :cond_4

    iget-object v11, v8, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->icon:Landroid/graphics/drawable/Drawable;

    iget v12, v8, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->iconSize:I

    iget-object v13, v8, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->rootView:Landroid/view/View;

    const-string v1, "rootView"

    if-eqz v13, :cond_3

    iget-object v14, v8, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->intent:Landroid/content/Intent;

    iget-object v15, v8, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->user:Landroid/os/UserHandle;

    if-eqz v15, :cond_2

    xor-int/lit8 v16, p4, 0x1

    const/16 v18, 0x1

    const/16 v19, 0x0

    const/16 v20, 0x200

    const/16 v21, 0x0

    move-object/from16 v17, v5

    invoke-static/range {v9 .. v21}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getFloatingIconView$default(Lcom/honeyspace/transition/floating/FloatingIconView$Companion;Landroid/view/View;Landroid/graphics/drawable/Drawable;ILandroid/view/View;Landroid/content/Intent;Landroid/os/UserHandle;ZLandroid/graphics/RectF;ZZILjava/lang/Object;)Lcom/honeyspace/transition/floating/FloatingIconView;

    move-result-object v6

    new-instance v2, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    const/4 v3, 0x0

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    invoke-direct {v2, v7, v9, v10, v3}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;-><init>([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;I)V

    new-instance v3, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-direct {v3, v6}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->addReleaseCheck(Lcom/honeyspace/transition/utils/ReleaseCheck;)V

    const/4 v10, 0x2

    new-array v11, v10, [I

    iget-object v12, v8, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->rootView:Landroid/view/View;

    if-eqz v12, :cond_1

    invoke-virtual {v12, v11}, Landroid/view/View;->getLocationOnScreen([I)V

    new-array v0, v10, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v10

    iget-object v0, v8, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS()J

    move-result-wide v0

    invoke-virtual {v10, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v10, v6}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getOpeningWindowAnimators$1;

    invoke-direct {v0, v8, v2}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$getOpeningWindowAnimators$1;-><init>(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)V

    invoke-virtual {v10, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    mul-float/2addr v0, v1

    iget v1, v5, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v0

    iput v1, v5, Landroid/graphics/RectF;->left:F

    iget v1, v5, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v0

    iput v1, v5, Landroid/graphics/RectF;->top:F

    iget v1, v5, Landroid/graphics/RectF;->right:F

    add-float/2addr v1, v0

    iput v1, v5, Landroid/graphics/RectF;->right:F

    iget v1, v5, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v1, v0

    iput v1, v5, Landroid/graphics/RectF;->bottom:F

    if-eqz v7, :cond_0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->getMultiValueUpdateListener([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Landroid/graphics/Rect;Landroid/graphics/RectF;Lcom/honeyspace/transition/floating/FloatingIconView;Z)Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->onUpdate(FZ)V

    iput-object v0, v8, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    :cond_0
    return-object v10

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2
    const-string v1, "user"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_4
    const-string v1, "target"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->wallpaperAnimator$delegate:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;

    return-object p0
.end method

.method private final getWallpaperTargetsByGesture()[Landroid/view/RemoteAnimationTarget;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->getWallpaperTargets()[Landroid/view/RemoteAnimationTarget;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "appEnterUpdateListener"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private static final onAnimationStart$lambda$0(Lbn/f;)V
    .locals 0

    check-cast p0, Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final playCancelAnimation(Landroid/animation/AnimatorSet;J)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v10, p2

    iget-object v2, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    const-string v3, "appWindowAnimator"

    const/4 v12, 0x0

    if-eqz v2, :cond_e

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->pause()V

    iget-object v2, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->cancelAnimationDelegate:Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v5

    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->getCurrentState()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->openState:Ljava/lang/String;

    const-string v8, "openState"

    if-eqz v7, :cond_d

    invoke-static {v7, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    if-eqz v2, :cond_2

    iget-object v7, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->openState:Ljava/lang/String;

    if-eqz v7, :cond_1

    const-string v9, "HOME"

    invoke-static {v7, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_1

    :cond_1
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_2
    move v4, v5

    :cond_3
    :goto_1
    iget-object v5, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->openState:Ljava/lang/String;

    if-eqz v5, :cond_c

    const-string v7, "playCancelAnimation - prev-"

    const-string v8, ", current-"

    const-string v9, ", byGesture-"

    invoke-static {v7, v5, v8, v6, v9}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v5, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    const-string v6, "appEnterUpdateListener"

    if-eqz v5, :cond_b

    invoke-virtual {v5, v10, v11, v4}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->onCancel(JZ)V

    new-instance v4, Landroid/animation/AnimatorSet;

    invoke-direct {v4}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v4, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->cancelAnimator:Landroid/animation/AnimatorSet;

    const-string v13, "cancelAnimator"

    if-eqz v2, :cond_5

    new-instance v2, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;

    invoke-direct {v2, p0, v1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;-><init>(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Landroid/animation/AnimatorSet;)V

    invoke-virtual {v4, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object v0, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->cancelAnimator:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :cond_4
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_5
    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v14

    invoke-virtual {v14, v10, v11}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v2, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_a

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getInterpolator()Landroid/animation/TimeInterpolator;

    move-result-object v2

    invoke-virtual {v14, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v2, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    if-eqz v2, :cond_9

    invoke-virtual {v14, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v2, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$3;

    invoke-direct {v2, p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$3;-><init>(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)V

    invoke-virtual {v14, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object v2, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->cancelAnimator:Landroid/animation/AnimatorSet;

    if-eqz v2, :cond_8

    invoke-virtual {v2, v14}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v4, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppClose:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    const/4 v7, 0x0

    const/16 v8, 0x8

    const/4 v9, 0x0

    move-wide/from16 v5, p2

    invoke-static/range {v2 .. v9}, Lcom/honeyspace/transition/anim/ContentsAnimator;->create$default(Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;JLandroid/animation/AnimatorSet;ILjava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    iget-object v2, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->rootView:Landroid/view/View;

    if-eqz v2, :cond_7

    invoke-virtual {v2, v3}, Landroid/view/View;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;

    move-result-object v2

    sget-object v6, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->WALLPAPER_KEY_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;

    const/4 v7, 0x0

    const/16 v8, 0x8

    const/4 v9, 0x0

    move-wide/from16 v4, p2

    invoke-static/range {v2 .. v9}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->closeStart$default(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;ZILjava/lang/Object;)V

    new-instance v2, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$4;

    invoke-direct {v2, p0, v1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$4;-><init>(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Landroid/animation/AnimatorSet;)V

    invoke-virtual {v14, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object v0, v0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->cancelAnimator:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :cond_6
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_7
    const-string v0, "rootView"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_8
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_9
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_a
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_b
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_c
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_d
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_e
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final prepareCancelRunnable(Landroid/animation/AnimatorSet;)V
    .locals 11

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->getCurrentState()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->openState:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->getTotalDuration()J

    move-result-wide v0

    const/4 v2, 0x2

    int-to-long v2, v2

    div-long v7, v0, v2

    div-long v9, v7, v2

    new-instance v0, Lcom/honeyspace/transition/delegate/a;

    move-object v4, v0

    move-object v5, p1

    move-object v6, p0

    invoke-direct/range {v4 .. v10}, Lcom/honeyspace/transition/delegate/a;-><init>(Landroid/animation/AnimatorSet;Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;JJ)V

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->cancelRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method private static final prepareCancelRunnable$lambda$2(Landroid/animation/AnimatorSet;Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;JJ)V
    .locals 13

    move-object v2, p0

    move-object v1, p1

    move-wide v7, p2

    move-wide/from16 v5, p4

    const-string v0, "$anim"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->getCurrentPlayTime()J

    move-result-wide v9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Run cancelRunnable - elapsed:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", min:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", additional:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-wide/16 v3, 0x0

    cmp-long v0, v9, v3

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    add-long v3, v9, v5

    cmp-long v0, v3, v7

    if-gez v0, :cond_1

    new-instance v11, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v11, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v12, Lcom/honeyspace/transition/delegate/a;

    move-object v0, v12

    move-object v1, p1

    move-object v2, p0

    move-wide v3, p2

    move-wide/from16 v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/delegate/a;-><init>(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Landroid/animation/AnimatorSet;JJ)V

    sub-long v0, v7, v9

    invoke-virtual {v11, v12, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    invoke-direct {p1, p0, v3, v4}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->playCancelAnimation(Landroid/animation/AnimatorSet;J)V

    :cond_2
    :goto_0
    return-void
.end method

.method private static final prepareCancelRunnable$lambda$2$lambda$1(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Landroid/animation/AnimatorSet;JJ)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$anim"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    add-long/2addr p2, p4

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->playCancelAnimation(Landroid/animation/AnimatorSet;J)V

    return-void
.end method

.method private final setId(I)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->id$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->$$delegatedProperties:[Lbn/o;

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

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    const-string v0, "endAnimation return by anim is not initialized"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "endAnimation"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->cancelAnimator:Landroid/animation/AnimatorSet;

    if-eqz p0, :cond_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->end()V

    goto :goto_0

    :cond_1
    const-string p0, "cancelAnimator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_0
    return-void

    :cond_3
    const-string p0, "animSet"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    const-string p0, "appWindowAnimator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public getComponentName()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->intent:Landroid/content/Intent;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getCornerRadius()F
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    if-eqz v0, :cond_1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->getCornerRadius()F

    move-result p0

    goto :goto_0

    :cond_0
    const-string p0, "appEnterUpdateListener"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/systemui/shared/system/QuickStepContract;->getWindowCornerRadius(Landroid/content/Context;)F

    move-result p0

    :goto_0
    return p0
.end method

.method public getCurrentRect()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appEnterUpdateListener:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    if-eqz p0, :cond_1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->getCurrentRect()Landroid/graphics/RectF;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, "appEnterUpdateListener"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    :goto_0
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
    new-instance p4, Landroid/animation/AnimatorSet;

    invoke-direct {p4}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object p4, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    const/4 p7, 0x0

    const/4 p8, 0x1

    move-object p3, p0

    move-object p5, p1

    move-object p6, p2

    .line 3
    invoke-direct/range {p3 .. p8}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->composeIconLaunchAnimator(Landroid/animation/AnimatorSet;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Z)V

    .line 4
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "animSet"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getIntent()Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->intent:Landroid/content/Intent;

    return-object p0
.end method

.method public getLaunchId()I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->getId()I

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
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lmm/f;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    const-string v2, "appWindowAnimator"

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->appWindowAnimator:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->getTotalDuration()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    new-instance v1, Lmm/f;

    invoke-direct {v1, v0, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v1, Lmm/f;

    invoke-direct {v1, p0, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-object v1
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public onAnimationCancelled()V
    .locals 1

    const-string v0, "onAnimationCancelled"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->onAnimationCancelled(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/RunnableList;->executeAllAndDestroy()V

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->endAnimation()V

    return-void
.end method

.method public bridge synthetic onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V
    .locals 0

    .line 1
    check-cast p5, Lcom/honeyspace/transition/anim/AnimationResult;

    invoke-virtual/range {p0 .. p5}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V

    return-void
.end method

.method public onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V
    .locals 15

    move-object v6, p0

    move-object/from16 v7, p5

    const-string v0, "onAnimationStart"

    .line 2
    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    move-object/from16 v2, p2

    invoke-virtual {v0, v2}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->isLauncherClosing([Landroid/view/RemoteAnimationTarget;)Z

    move-result v5

    .line 4
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v1, v6, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    move-object v0, p0

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    .line 5
    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->composeIconLaunchAnimator(Landroid/animation/AnimatorSet;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Z)V

    .line 6
    sget-object v8, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    iget-object v9, v6, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    const-string v0, "animSet"

    const/4 v1, 0x0

    if-eqz v9, :cond_6

    sget-object v10, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_LAUNCH_FROM_ICON:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    iget-object v11, v6, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->rootView:Landroid/view/View;

    if-eqz v11, :cond_5

    const/4 v12, 0x0

    const/16 v13, 0x8

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lcom/honeyspace/common/performance/JankWrapper;->addCujInstrumentation$default(Lcom/honeyspace/common/performance/JankWrapper;Landroid/animation/Animator;Lcom/honeyspace/common/performance/JankWrapper$CUJ;Landroid/view/View;Ljava/lang/String;ILjava/lang/Object;)V

    if-eqz v7, :cond_4

    .line 7
    iget-object v2, v6, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->animSet:Landroid/animation/AnimatorSet;

    if-eqz v2, :cond_3

    .line 8
    iget-object v0, v6, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->target:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 9
    iget-object v3, v6, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    if-nez v3, :cond_0

    move-object v3, v1

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$onAnimationStart$1;

    iget-object v4, v6, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    invoke-static {v4}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-direct {v3, v4}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$onAnimationStart$1;-><init>(Ljava/lang/Object;)V

    :goto_0
    const/4 v4, 0x0

    if-eqz v3, :cond_1

    new-instance v1, Lcom/honeyspace/transition/delegate/b;

    invoke-direct {v1, v3, v4}, Lcom/honeyspace/transition/delegate/b;-><init>(Lkotlin/jvm/internal/j;I)V

    .line 10
    :cond_1
    invoke-virtual {v7, v2, v0, v1, v4}, Lcom/honeyspace/transition/anim/AnimationResult;->setAnimation(Landroid/animation/AnimatorSet;Landroid/content/Context;Ljava/lang/Runnable;Z)V

    goto :goto_1

    :cond_2
    const-string v0, "target"

    .line 11
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    .line 12
    :cond_3
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    :goto_1
    return-void

    :cond_5
    const-string v0, "rootView"

    .line 13
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public playAppEnterCancelRunnable()V
    .locals 2

    const-string v0, "playAppEnterCancelRunnable"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->cancelRunnable:Ljava/lang/Runnable;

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
    .locals 1

    const-string v0, "playTransferCallback"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public setCancelAnimationDelegate(Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;)V
    .locals 1

    const-string v0, "delegate"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "setCancelAnimationDelegate"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->cancelAnimationDelegate:Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;

    return-void
.end method

.method public setInfo(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;)V
    .locals 2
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

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->setId(I)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->target:Landroid/view/View;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getIconSize()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->iconSize:I

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    const-string v1, "info.targetView.rootView"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->rootView:Landroid/view/View;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getIntent()Landroid/content/Intent;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->intent:Landroid/content/Intent;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->user:Landroid/os/UserHandle;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->taskStartParams:Ljava/util/LinkedHashMap;

    iput-object p3, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    return-void
.end method

.method public final setIntent(Landroid/content/Intent;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->intent:Landroid/content/Intent;

    return-void
.end method
