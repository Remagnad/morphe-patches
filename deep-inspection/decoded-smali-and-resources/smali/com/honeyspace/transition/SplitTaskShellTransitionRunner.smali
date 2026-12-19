.class public final Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;
.super Landroid/window/IRemoteTransition$Stub;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$Companion;

.field public static final DEGREE_270:I = 0x3

.field public static final PRIMARY:I = 0x0

.field public static final RECENTS_LAUNCH_DURATION_MS:J = 0x150L

.field public static final SECONDARY:I = 0x1

.field public static final SPLIT_DIVIDER_ANIM_DURATION_MS:J = 0x64L

.field public static final TERTIARY:I = 0x2


# instance fields
.field private animEndCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private animStartCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private animate:Z

.field private cellPosition:I

.field public endCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private initialWindowRadius:F

.field public progressCallback:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private sideLaunchAnimator:Landroid/animation/Animator;

.field private final tag:Ljava/lang/String;

.field public targetView:Landroid/view/View;

.field private thumbnailRect:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->Companion:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$Companion;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroid/window/IRemoteTransition$Stub;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->scope:Lkotlinx/coroutines/CoroutineScope;

    const-string p1, "SplitTaskShellTransitionRunner"

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->tag:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->thumbnailRect:Ljava/util/List;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->animate:Z

    sget-object p1, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$animStartCallback$1;->INSTANCE:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$animStartCallback$1;

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->animStartCallback:Lum/a;

    sget-object p1, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$animEndCallback$1;->INSTANCE:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$animEndCallback$1;

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->animEndCallback:Lum/a;

    return-void
.end method

.method public static synthetic a(Landroid/window/IRemoteTransitionFinishedCallback;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->startAnimation$lambda$0(Landroid/window/IRemoteTransitionFinishedCallback;)V

    return-void
.end method

.method public static final synthetic access$composeRecentsSplitLaunchAnimator(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->composeRecentsSplitLaunchAnimator(Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static final synthetic access$getAnimEndCallback$p(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;)Lum/a;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->animEndCallback:Lum/a;

    return-object p0
.end method

.method public static final synthetic access$getAnimStartCallback$p(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;)Lum/a;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->animStartCallback:Lum/a;

    return-object p0
.end method

.method public static final synthetic access$getSideLaunchAnimator$p(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;)Landroid/animation/Animator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->sideLaunchAnimator:Landroid/animation/Animator;

    return-object p0
.end method

.method public static final synthetic access$release(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;[Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->release([Landroid/view/RemoteAnimationTarget;)V

    return-void
.end method

.method public static final synthetic access$setAnimEndCallback$p(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;Lum/a;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->animEndCallback:Lum/a;

    return-void
.end method

.method public static final synthetic access$setAnimStartCallback$p(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;Lum/a;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->animStartCallback:Lum/a;

    return-void
.end method

.method public static synthetic b(Ljava/util/ArrayList;Lcom/honeyspace/transition/utils/SurfaceTransaction;ZLandroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->createSplitAuxiliarySurfacesAnimator$lambda$5$lambda$2(Ljava/util/ArrayList;Lcom/honeyspace/transition/utils/SurfaceTransaction;ZLandroid/animation/ValueAnimator;)V

    return-void
.end method

.method private final composeRecentsLaunchAnimator(Landroid/animation/AnimatorSet;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)V
    .locals 7

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->createRecentsWindowAnimator(Landroid/animation/AnimatorSet;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p4

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->createSplitAuxiliarySurfacesAnimator$default(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;Landroid/animation/AnimatorSet;[Landroid/view/RemoteAnimationTarget;ZZILjava/lang/Object;)V

    return-void
.end method

.method private final composeRecentsSplitLaunchAnimator(Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Ljava/lang/Runnable;)V
    .locals 11

    new-instance v7, Lkotlin/jvm/internal/z;

    invoke-direct {v7}, Lkotlin/jvm/internal/z;-><init>()V

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/android/systemui/shared/system/RemoteAnimationTargetCompat;->wrapApps(Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Landroid/util/ArrayMap;)[Landroid/view/RemoteAnimationTarget;

    move-result-object v1

    iput-object v1, v7, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    const/4 v1, 0x1

    invoke-static {p1, v1, p2, v0}, Lcom/android/systemui/shared/system/RemoteAnimationTargetCompat;->wrapNonApps(Landroid/window/TransitionInfo;ZLandroid/view/SurfaceControl$Transaction;Landroid/util/ArrayMap;)[Landroid/view/RemoteAnimationTarget;

    move-result-object v8

    const/4 v1, 0x0

    invoke-static {p1, v1, p2, v0}, Lcom/android/systemui/shared/system/RemoteAnimationTargetCompat;->wrapNonApps(Landroid/window/TransitionInfo;ZLandroid/view/SurfaceControl$Transaction;Landroid/util/ArrayMap;)[Landroid/view/RemoteAnimationTarget;

    move-result-object p1

    iget-object v0, v7, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    const-string v1, "appTargets"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, [Landroid/view/RemoteAnimationTarget;

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->getSortedTargets([Landroid/view/RemoteAnimationTarget;)[Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    iput-object v0, v7, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->getTargetView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x31

    const-string v2, "Enter form GroupedTaskView"

    invoke-static {v0, v1, v2}, Lcom/android/systemui/shared/system/InteractionJankMonitorWrapper;->begin(Landroid/view/View;ILjava/lang/String;)V

    new-instance v9, Landroid/animation/AnimatorSet;

    invoke-direct {v9}, Landroid/animation/AnimatorSet;-><init>()V

    new-instance v10, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;

    move-object v0, v10

    move-object v1, v7

    move-object v2, p2

    move-object v3, p0

    move-object v4, p3

    move-object v5, v8

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;-><init>(Lkotlin/jvm/internal/z;Landroid/view/SurfaceControl$Transaction;Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;Ljava/lang/Runnable;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)V

    invoke-virtual {v9, v10}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-boolean p2, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->animate:Z

    if-eqz p2, :cond_0

    iget-object p2, v7, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p2, [Landroid/view/RemoteAnimationTarget;

    invoke-direct {p0, v9, p2, v8, p1}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->composeRecentsLaunchAnimator(Landroid/animation/AnimatorSet;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)V

    :cond_0
    invoke-virtual {v9}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method private final createRecentsWindowAnimator(Landroid/animation/AnimatorSet;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)V
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    if-eqz v8, :cond_4

    array-length v1, v8

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-nez v1, :cond_0

    move v1, v11

    goto :goto_0

    :cond_0
    move v1, v12

    :goto_0
    if-eqz v1, :cond_1

    goto/16 :goto_3

    :cond_1
    new-instance v13, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-direct {v13, v8, v9, v10, v12}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;-><init>([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;I)V

    new-instance v15, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->getTargetView()Landroid/view/View;

    move-result-object v1

    invoke-direct {v15, v1}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    invoke-virtual {v13, v15}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->addReleaseCheck(Lcom/honeyspace/transition/utils/ReleaseCheck;)V

    iget-object v1, v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->thumbnailRect:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v11

    if-eqz v1, :cond_2

    array-length v1, v8

    iget-object v2, v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->thumbnailRect:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-le v1, v2, :cond_2

    iget-object v1, v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->thumbnailRect:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "invalid thumbnail rect size: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->thumbnailRect:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    array-length v2, v8

    :goto_1
    if-ge v1, v2, :cond_2

    iget-object v3, v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->thumbnailRect:Ljava/util/List;

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    array-length v14, v8

    move v7, v12

    :goto_2
    if-ge v7, v14, :cond_3

    aget-object v6, v8, v7

    new-instance v5, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    new-array v1, v11, [Landroid/view/RemoteAnimationTarget;

    aput-object v6, v1, v12

    invoke-virtual {v13}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getTargetMode()I

    move-result v2

    invoke-direct {v5, v1, v9, v10, v2}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;-><init>([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;I)V

    invoke-direct {v0, v6}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->getRotationDelta(Landroid/view/RemoteAnimationTarget;)I

    move-result v25

    sget-object v4, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0xc

    const/16 v19, 0x0

    move-object v1, v4

    move-object/from16 v2, p2

    move/from16 v3, v25

    move-object v11, v4

    move/from16 v4, v16

    move-object/from16 v20, v5

    move/from16 v5, v17

    move-object v12, v6

    move/from16 v6, v18

    move v8, v7

    move-object/from16 v7, v19

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getWindowTargetBounds$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IIZILjava/lang/Object;)Landroid/graphics/Rect;

    move-result-object v1

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    sget-object v1, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->INSTANCE:Lcom/honeyspace/transition/utils/TaskLaunchTransition;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->getTargetView()Landroid/view/View;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->getProgressCallback()Lum/c;

    move-result-object v16

    iget v4, v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->initialWindowRadius:F

    iget-object v5, v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->thumbnailRect:Ljava/util/List;

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Rect;

    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iget-object v5, v12, Landroid/view/RemoteAnimationTarget;->startBounds:Landroid/graphics/Rect;

    const-string v7, "appTarget.startBounds"

    invoke-static {v5, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iget-object v5, v12, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    const-string v9, "appTarget.localBounds"

    invoke-static {v5, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iget-object v5, v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->thumbnailRect:Ljava/util/List;

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Rect;

    invoke-static {v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRectRatio(Landroid/graphics/Rect;)F

    move-result v5

    invoke-virtual {v11, v12, v5}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getCroppedInset(Landroid/view/RemoteAnimationTarget;F)Landroid/graphics/RectF;

    move-result-object v23

    const/16 v24, 0x0

    const/16 v27, 0x200

    const/16 v28, 0x0

    move v5, v14

    move-object v14, v1

    move-object v1, v15

    move-object v15, v3

    move/from16 v17, v4

    move-object/from16 v18, v20

    move-object/from16 v19, v1

    move-object/from16 v20, v6

    move-object/from16 v21, v7

    move-object/from16 v22, v9

    move-object/from16 v26, v2

    invoke-static/range {v14 .. v28}, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->createTaskLeashAnimator$default(Lcom/honeyspace/transition/utils/TaskLaunchTransition;Landroid/view/View;Lum/c;FLcom/honeyspace/transition/remote/RemoteAnimationTargets;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;ZILandroid/graphics/RectF;ILjava/lang/Object;)Landroid/animation/Animator;

    move-result-object v2

    move-object/from16 v3, p1

    invoke-virtual {v3, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    add-int/lit8 v7, v8, 0x1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object v15, v1

    move v14, v5

    const/4 v11, 0x1

    const/4 v12, 0x0

    goto/16 :goto_2

    :cond_3
    return-void

    :cond_4
    :goto_3
    const-string v1, "no appTargets."

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final createSplitAuxiliarySurfacesAnimator(Landroid/animation/AnimatorSet;[Landroid/view/RemoteAnimationTarget;ZZ)V
    .locals 4

    if-eqz p2, :cond_8

    array-length p0, p2

    const/4 v0, 0x1

    if-nez p0, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p2}, Lzn/a;->O([Ljava/lang/Object;)Lx0/f;

    move-result-object p2

    :cond_2
    :goto_1
    invoke-virtual {p2}, Lx0/f;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p2}, Lx0/f;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/RemoteAnimationTarget;

    iget-object v2, v1, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    iget v1, v1, Landroid/view/RemoteAnimationTarget;->windowType:I

    const/16 v3, 0x7f2

    if-ne v1, v3, :cond_2

    invoke-virtual {v2}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_4

    return-void

    :cond_4
    new-instance p2, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    if-nez p4, :cond_6

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/SurfaceControl;

    const-string p4, "leash"

    invoke-static {p1, p4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setVisibility(Z)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    goto :goto_2

    :cond_5
    invoke-virtual {p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->apply()V

    invoke-virtual {p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->close()V

    return-void

    :cond_6
    const/4 p4, 0x2

    new-array p4, p4, [F

    fill-array-data p4, :array_0

    invoke-static {p4}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p4

    new-instance v1, Lr8/c;

    invoke-direct {v1, p0, p2, p3, v0}, Lr8/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;ZI)V

    invoke-virtual {p4, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$createSplitAuxiliarySurfacesAnimator$lambda$5$$inlined$doOnStart$1;

    invoke-direct {v0, p3, p0, p2}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$createSplitAuxiliarySurfacesAnimator$lambda$5$$inlined$doOnStart$1;-><init>(ZLjava/util/ArrayList;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    invoke-virtual {p4, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$createSplitAuxiliarySurfacesAnimator$lambda$5$$inlined$doOnEnd$1;

    invoke-direct {v0, p3, p0, p2}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$createSplitAuxiliarySurfacesAnimator$lambda$5$$inlined$doOnEnd$1;-><init>(ZLjava/util/ArrayList;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    invoke-virtual {p4, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    const-wide/16 v0, 0x64

    invoke-virtual {p4, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    if-eqz p3, :cond_7

    const-wide/16 p2, 0xec

    invoke-virtual {p4, p2, p3}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    :cond_7
    invoke-virtual {p1, p4}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :cond_8
    :goto_3
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static synthetic createSplitAuxiliarySurfacesAnimator$default(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;Landroid/animation/AnimatorSet;[Landroid/view/RemoteAnimationTarget;ZZILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x1

    if-eqz p6, :cond_0

    move p3, v0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    move p4, v0

    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->createSplitAuxiliarySurfacesAnimator(Landroid/animation/AnimatorSet;[Landroid/view/RemoteAnimationTarget;ZZ)V

    return-void
.end method

.method private static final createSplitAuxiliarySurfacesAnimator$lambda$5$lambda$2(Ljava/util/ArrayList;Lcom/honeyspace/transition/utils/SurfaceTransaction;ZLandroid/animation/ValueAnimator;)V
    .locals 2

    const-string v0, "$auxiliarySurfaces"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$transaction"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p3

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceControl;

    invoke-virtual {v0}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p2, v1, :cond_1

    move v1, p3

    goto :goto_1

    :cond_1
    int-to-float v1, v1

    sub-float/2addr v1, p3

    :goto_1
    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->apply()V

    return-void
.end method

.method private final getRotationDelta(Landroid/view/RemoteAnimationTarget;)I
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->getTargetView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    iget-object p1, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object p1, p1, Landroid/app/ActivityManager$RunningTaskInfo;->configuration:Landroid/content/res/Configuration;

    iget-object p1, p1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {p1}, Landroid/app/WindowConfiguration;->getDisplayRotation()I

    move-result p1

    sub-int/2addr p1, p0

    if-gez p1, :cond_1

    add-int/lit8 p1, p1, 0x4

    :cond_1
    return p1
.end method

.method private final getSortedTargets([Landroid/view/RemoteAnimationTarget;)[Landroid/view/RemoteAnimationTarget;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->cellPosition:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/Object;

    const/4 v6, 0x2

    if-eqz v2, :cond_1

    move v8, v6

    goto :goto_1

    :cond_1
    const/4 v8, 0x3

    :goto_1
    invoke-static {v5, v4, v8}, Lnm/j;->e1([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Landroid/view/RemoteAnimationTarget;

    array-length v8, v1

    move v9, v4

    :goto_2
    if-ge v9, v8, :cond_1c

    aget-object v10, v1, v9

    iget-object v11, v10, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v11, v11, Landroid/app/ActivityManager$RunningTaskInfo;->configuration:Landroid/content/res/Configuration;

    iget-object v11, v11, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v11}, Landroid/app/WindowConfiguration;->getStagePosition()I

    move-result v11

    iget v12, v10, Landroid/view/RemoteAnimationTarget;->taskId:I

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "appTarget taskId: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", position: "

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/16 v12, 0x40

    const/16 v13, 0x20

    const/16 v14, 0x10

    const/16 v15, 0x8

    if-eqz v2, :cond_6

    if-eq v11, v15, :cond_5

    if-eq v11, v14, :cond_4

    if-eq v11, v13, :cond_3

    if-eq v11, v12, :cond_2

    goto/16 :goto_3

    :cond_2
    aput-object v10, v5, v3

    goto/16 :goto_3

    :cond_3
    aput-object v10, v5, v3

    goto/16 :goto_3

    :cond_4
    aput-object v10, v5, v4

    goto/16 :goto_3

    :cond_5
    aput-object v10, v5, v4

    goto/16 :goto_3

    :cond_6
    iget v7, v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->cellPosition:I

    if-ne v7, v11, :cond_7

    aput-object v10, v5, v6

    :cond_7
    const/16 v6, 0x48

    const/16 v12, 0x30

    const/16 v13, 0x18

    if-eq v7, v13, :cond_17

    const/16 v13, 0x60

    if-eq v7, v12, :cond_12

    if-eq v7, v6, :cond_d

    if-eq v7, v13, :cond_8

    goto/16 :goto_3

    :cond_8
    if-eq v11, v15, :cond_c

    if-eq v11, v14, :cond_b

    if-eq v11, v12, :cond_a

    if-eq v11, v6, :cond_9

    goto/16 :goto_3

    :cond_9
    aput-object v10, v5, v3

    goto/16 :goto_3

    :cond_a
    aput-object v10, v5, v3

    goto :goto_3

    :cond_b
    aput-object v10, v5, v4

    goto :goto_3

    :cond_c
    aput-object v10, v5, v4

    goto :goto_3

    :cond_d
    if-eq v11, v14, :cond_11

    const/16 v6, 0x18

    if-eq v11, v6, :cond_10

    const/16 v6, 0x20

    if-eq v11, v6, :cond_f

    if-eq v11, v13, :cond_e

    goto :goto_3

    :cond_e
    aput-object v10, v5, v3

    goto :goto_3

    :cond_f
    aput-object v10, v5, v3

    goto :goto_3

    :cond_10
    aput-object v10, v5, v4

    goto :goto_3

    :cond_11
    aput-object v10, v5, v4

    goto :goto_3

    :cond_12
    if-eq v11, v15, :cond_16

    const/16 v6, 0x18

    if-eq v11, v6, :cond_15

    const/16 v6, 0x40

    if-eq v11, v6, :cond_14

    if-eq v11, v13, :cond_13

    goto :goto_3

    :cond_13
    aput-object v10, v5, v3

    goto :goto_3

    :cond_14
    aput-object v10, v5, v3

    goto :goto_3

    :cond_15
    aput-object v10, v5, v4

    goto :goto_3

    :cond_16
    aput-object v10, v5, v4

    goto :goto_3

    :cond_17
    const/16 v7, 0x20

    if-eq v11, v7, :cond_1b

    if-eq v11, v12, :cond_1a

    const/16 v7, 0x40

    if-eq v11, v7, :cond_19

    if-eq v11, v6, :cond_18

    goto :goto_3

    :cond_18
    aput-object v10, v5, v4

    goto :goto_3

    :cond_19
    aput-object v10, v5, v3

    goto :goto_3

    :cond_1a
    aput-object v10, v5, v4

    goto :goto_3

    :cond_1b
    aput-object v10, v5, v3

    :goto_3
    add-int/lit8 v9, v9, 0x1

    const/4 v6, 0x2

    goto/16 :goto_2

    :cond_1c
    if-eqz v2, :cond_1d

    aget-object v1, v1, v4

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->getRotationDelta(Landroid/view/RemoteAnimationTarget;)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1d

    aget-object v0, v5, v3

    aget-object v1, v5, v4

    aput-object v1, v5, v3

    aput-object v0, v5, v4

    :cond_1d
    return-object v5
.end method

.method private final release([Landroid/view/RemoteAnimationTarget;)V
    .locals 3

    if-eqz p1, :cond_2

    array-length p0, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p0, :cond_2

    aget-object v1, p1, v0

    if-eqz v1, :cond_1

    iget-object v2, v1, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    if-eqz v2, :cond_0

    iget-object v2, v1, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-virtual {v2}, Landroid/view/SurfaceControl;->release()V

    :cond_0
    iget-object v2, v1, Landroid/view/RemoteAnimationTarget;->startLeash:Landroid/view/SurfaceControl;

    if-eqz v2, :cond_1

    iget-object v1, v1, Landroid/view/RemoteAnimationTarget;->startLeash:Landroid/view/SurfaceControl;

    invoke-virtual {v1}, Landroid/view/SurfaceControl;->release()V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static final startAnimation$lambda$0(Landroid/window/IRemoteTransitionFinishedCallback;)V
    .locals 3

    const-string v0, "$finishCallback"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    :try_start_0
    invoke-interface {p0, v0, v0}, Landroid/window/IRemoteTransitionFinishedCallback;->onTransitionFinished(Landroid/window/WindowContainerTransaction;Landroid/view/SurfaceControl$Transaction;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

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
.end method


# virtual methods
.method public final getEndCallback()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->endCallback:Lum/a;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "endCallback"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getProgressCallback()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->progressCallback:Lum/c;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "progressCallback"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTargetView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->targetView:Landroid/view/View;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "targetView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public mergeAnimation(Landroid/os/IBinder;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Landroid/os/IBinder;Landroid/window/IRemoteTransitionFinishedCallback;)V
    .locals 1

    const-string v0, "transition"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "info"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "t"

    invoke-static {p3, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "mergeTarget"

    invoke-static {p4, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "finishCallback"

    invoke-static {p5, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "mergeAnimation"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final setCallbacks(Lum/a;Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "startCallback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "endCallback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->animStartCallback:Lum/a;

    iput-object p2, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->animEndCallback:Lum/a;

    return-void
.end method

.method public final setEndCallback(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->endCallback:Lum/a;

    return-void
.end method

.method public final setInfo(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;)V
    .locals 1

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getCellPosition()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->cellPosition:I

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->setTargetView(Landroid/view/View;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getAnimate()Z

    move-result v0

    iput-boolean v0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->animate:Z

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getCornerRadius()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->initialWindowRadius:F

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getProgressCallback()Lum/c;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->setProgressCallback(Lum/c;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getThumbnailRects()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->thumbnailRect:Ljava/util/List;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getEndCallback()Lum/a;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->setEndCallback(Lum/a;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getSideLaunchAnimator()Landroid/animation/Animator;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->sideLaunchAnimator:Landroid/animation/Animator;

    return-void
.end method

.method public final setProgressCallback(Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->progressCallback:Lum/c;

    return-void
.end method

.method public final setTargetView(Landroid/view/View;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->targetView:Landroid/view/View;

    return-void
.end method

.method public startAnimation(Landroid/os/IBinder;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Landroid/window/IRemoteTransitionFinishedCallback;)V
    .locals 11

    const-string v0, "token"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "info"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "t"

    invoke-static {p3, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "finishCallback"

    invoke-static {p4, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->animate:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "split task startAnimation, animate: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v4, Lcom/honeyspace/transition/a;

    const/4 p1, 0x1

    invoke-direct {v4, p4, p1}, Lcom/honeyspace/transition/a;-><init>(Landroid/window/IRemoteTransitionFinishedCallback;I)V

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v6

    const/4 v7, 0x0

    new-instance v8, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;

    const/4 v5, 0x0

    move-object v0, v8

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;-><init>(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Ljava/lang/Runnable;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x2

    const/4 v10, 0x0

    move-object v5, p1

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
