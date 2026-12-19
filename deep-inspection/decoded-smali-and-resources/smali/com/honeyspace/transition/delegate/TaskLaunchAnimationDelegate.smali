.class public final Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field static final synthetic $$delegatedProperties:[Lbn/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lbn/o;"
        }
    .end annotation
.end field


# instance fields
.field private anim:Landroid/animation/AnimatorSet;

.field private final contentsAnimator$delegate:Ljava/util/Map;

.field private endCallback:Lcom/honeyspace/transition/utils/RunnableList;

.field private initialWindowRadius:F

.field private isRealSnapshot:Z

.field private needContentsAnimation:Z

.field public progressCallback:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

.field private sideLaunchAnimator:Landroid/animation/Animator;

.field private final tag:Ljava/lang/String;

.field private targetView:Landroid/view/View;

.field private thumbnailRect:Landroid/graphics/Rect;

.field private windowAnimator:Landroid/animation/Animator;


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x1

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/s;

    const-string v2, "contentsAnimator"

    const-string v3, "getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;"

    const-class v4, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    const/4 v5, 0x0

    invoke-direct {v1, v4, v2, v3, v5}, Lkotlin/jvm/internal/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object v2, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aput-object v1, v0, v5

    sput-object v0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/sdk/HoneyScreenManager;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Lcom/honeyspace/transition/anim/BaseAppTransition;",
            ">;)V"
        }
    .end annotation

    const-string v0, "screenMgr"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitions"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    const-string p1, "TaskLaunchAnimationDelegate"

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->tag:Ljava/lang/String;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->thumbnailRect:Landroid/graphics/Rect;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->isRealSnapshot:Z

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->contentsAnimator$delegate:Ljava/util/Map;

    return-void
.end method

.method public static synthetic a(Lum/a;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->setInfo$lambda$3$lambda$2(Lum/a;)V

    return-void
.end method

.method public static final synthetic access$getNeedContentsAnimation$p(Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->needContentsAnimation:Z

    return p0
.end method

.method public static final synthetic access$getSideLaunchAnimator$p(Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;)Landroid/animation/Animator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->sideLaunchAnimator:Landroid/animation/Animator;

    return-object p0
.end method

.method public static final synthetic access$release(Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;[Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->release([Landroid/view/RemoteAnimationTarget;)V

    return-void
.end method

.method private final createRecentsWindowAnimator(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)Landroid/animation/Animator;
    .locals 17

    move-object/from16 v0, p0

    new-instance v5, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    iget-object v1, v0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->targetView:Landroid/view/View;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-direct {v5, v1}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    move-object/from16 v4, p1

    invoke-virtual {v4, v5}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->addReleaseCheck(Lcom/honeyspace/transition/utils/ReleaseCheck;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getApps()[Landroid/view/RemoteAnimationTarget;

    move-result-object v1

    invoke-static {v1}, Lnm/j;->g1([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/RemoteAnimationTarget;

    sget-object v2, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->INSTANCE:Lcom/honeyspace/transition/utils/TaskLaunchTransition;

    iget-object v3, v0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->targetView:Landroid/view/View;

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->getProgressCallback()Lum/c;

    move-result-object v6

    iget v7, v0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->initialWindowRadius:F

    iget-object v8, v0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->thumbnailRect:Landroid/graphics/Rect;

    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9, v8}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    if-eqz v1, :cond_0

    iget-object v8, v1, Landroid/view/RemoteAnimationTarget;->startBounds:Landroid/graphics/Rect;

    if-eqz v8, :cond_0

    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10, v8}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    move-object v8, v10

    goto :goto_0

    :cond_0
    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    :goto_0
    if-eqz v1, :cond_1

    iget-object v10, v1, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    if-eqz v10, :cond_1

    new-instance v11, Landroid/graphics/RectF;

    invoke-direct {v11, v10}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    move-object v10, v11

    goto :goto_1

    :cond_1
    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    :goto_1
    if-eqz v1, :cond_2

    sget-object v11, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    iget-object v12, v0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->thumbnailRect:Landroid/graphics/Rect;

    invoke-static {v12}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRectRatio(Landroid/graphics/Rect;)F

    move-result v12

    invoke-virtual {v11, v1, v12}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getCroppedInset(Landroid/view/RemoteAnimationTarget;F)Landroid/graphics/RectF;

    move-result-object v1

    if-nez v1, :cond_3

    :cond_2
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    :cond_3
    move-object v11, v1

    iget-boolean v12, v0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->isRealSnapshot:Z

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xc00

    const/16 v16, 0x0

    move-object v0, v2

    move-object v1, v3

    move-object v2, v6

    move v3, v7

    move-object/from16 v4, p1

    move-object v6, v9

    move-object v7, v8

    move-object v8, v10

    move-object v9, v11

    move v10, v12

    move v11, v13

    move-object v12, v14

    move v13, v15

    move-object/from16 v14, v16

    invoke-static/range {v0 .. v14}, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->createTaskLeashAnimator$default(Lcom/honeyspace/transition/utils/TaskLaunchTransition;Landroid/view/View;Lum/c;FLcom/honeyspace/transition/remote/RemoteAnimationTargets;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;ZILandroid/graphics/RectF;ILjava/lang/Object;)Landroid/animation/Animator;

    move-result-object v0

    return-object v0
.end method

.method private final getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->contentsAnimator$delegate:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/anim/ContentsAnimator;

    return-object p0
.end method

.method private final release([Landroid/view/RemoteAnimationTarget;)V
    .locals 3

    if-eqz p1, :cond_2

    array-length p0, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p0, :cond_2

    aget-object v1, p1, v0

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

.method private static final setInfo$lambda$3$lambda$2(Lum/a;)V
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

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

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->windowAnimator:Landroid/animation/Animator;

    if-eqz v0, :cond_2

    const-string v0, "endAnimation"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->windowAnimator:Landroid/animation/Animator;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->anim:Landroid/animation/AnimatorSet;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->cancel()V

    goto :goto_0

    :cond_0
    const-string p0, "anim"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "windowAnimator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_0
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
    .locals 0

    .line 2
    invoke-static/range {p0 .. p8}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getCurrentShellAnimator(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZ)Landroid/animation/AnimatorSet;

    move-result-object p0

    return-object p0
.end method

.method public final getEndCallback()Lcom/honeyspace/transition/utils/RunnableList;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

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

.method public final getProgressCallback()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->progressCallback:Lum/c;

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

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTargetView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->targetView:Landroid/view/View;

    return-object p0
.end method

.method public onAnimationCancelled()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->onAnimationCancelled(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
.end method

.method public bridge synthetic onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V
    .locals 0

    .line 1
    check-cast p5, Lcom/honeyspace/transition/anim/AnimationResult;

    invoke-virtual/range {p0 .. p5}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V

    return-void
.end method

.method public onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V
    .locals 25

    move-object/from16 v6, p0

    move-object/from16 v7, p5

    const-string v0, "single task onAnimationStart"

    .line 2
    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object v15, v6, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->targetView:Landroid/view/View;

    const/4 v14, 0x0

    if-nez v15, :cond_1

    const-string v0, "targetView is null"

    .line 4
    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v7, :cond_0

    .line 5
    invoke-virtual {v7, v14, v14}, Lcom/honeyspace/transition/anim/AnimationResult;->setAnimation(Landroid/animation/AnimatorSet;Landroid/content/Context;)V

    :cond_0
    return-void

    :cond_1
    if-eqz v15, :cond_9

    .line 6
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v0, v6, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->anim:Landroid/animation/AnimatorSet;

    .line 7
    iget-object v0, v6, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v1, Lcom/honeyspace/sdk/HoneyScreen$Name;->RECENTS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->getScreen(Lcom/honeyspace/sdk/HoneyScreen$Name;)Lcom/honeyspace/sdk/HoneyScreen;

    move-result-object v2

    .line 8
    iget-object v8, v6, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->anim:Landroid/animation/AnimatorSet;

    const-string v16, "anim"

    if-eqz v8, :cond_8

    new-instance v9, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;

    move-object v0, v9

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;-><init>(Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;Lcom/honeyspace/sdk/HoneyScreen;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)V

    invoke-virtual {v8, v9}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 9
    sget-object v8, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    .line 10
    iget-object v9, v6, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->anim:Landroid/animation/AnimatorSet;

    if-eqz v9, :cond_7

    .line 11
    sget-object v10, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_LAUNCH_FROM_RECENTS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const/4 v12, 0x0

    const/16 v13, 0x8

    const/4 v0, 0x0

    move-object v11, v15

    move-object v1, v14

    move-object v14, v0

    .line 12
    invoke-static/range {v8 .. v14}, Lcom/honeyspace/common/performance/JankWrapper;->addCujInstrumentation$default(Lcom/honeyspace/common/performance/JankWrapper;Landroid/animation/Animator;Lcom/honeyspace/common/performance/JankWrapper$CUJ;Landroid/view/View;Ljava/lang/String;ILjava/lang/Object;)V

    .line 13
    new-instance v0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    const/4 v2, 0x0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    invoke-direct {v0, v3, v4, v5, v2}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;-><init>([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;I)V

    .line 14
    iget-boolean v2, v6, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->needContentsAnimation:Z

    if-eqz v2, :cond_3

    .line 15
    sget-object v17, Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;->INSTANCE:Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;

    .line 16
    iget-object v2, v6, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    const/16 v20, 0x0

    const/16 v21, 0x4

    const/16 v22, 0x0

    move-object/from16 v18, v0

    move-object/from16 v19, v2

    .line 17
    invoke-static/range {v17 .. v22}, Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;->createLeashAnimator$default(Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;Lcom/honeyspace/transition/remote/RemoteAnimationTargets;Lcom/honeyspace/sdk/HoneyScreenManager;ZILjava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 18
    iget-object v2, v6, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->anim:Landroid/animation/AnimatorSet;

    if-eqz v2, :cond_2

    invoke-virtual {v2, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 19
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;

    move-result-object v17

    .line 20
    iget-object v2, v6, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    .line 21
    sget-object v19, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppClose:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    .line 22
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide v20

    const/16 v22, 0x0

    const/16 v23, 0x8

    const/16 v24, 0x0

    move-object/from16 v18, v2

    .line 23
    invoke-static/range {v17 .. v24}, Lcom/honeyspace/transition/anim/ContentsAnimator;->create$default(Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;JLandroid/animation/AnimatorSet;ILjava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v0

    goto :goto_0

    .line 24
    :cond_2
    invoke-static/range {v16 .. v16}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    .line 25
    :cond_3
    invoke-direct {v6, v0}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->createRecentsWindowAnimator(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)Landroid/animation/Animator;

    move-result-object v0

    .line 26
    :goto_0
    iput-object v0, v6, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->windowAnimator:Landroid/animation/Animator;

    .line 27
    iget-object v2, v6, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->anim:Landroid/animation/AnimatorSet;

    if-eqz v2, :cond_6

    if-eqz v0, :cond_5

    invoke-virtual {v2, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    if-eqz v7, :cond_9

    .line 28
    iget-object v0, v6, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->anim:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_4

    invoke-virtual {v15}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v7, v0, v1}, Lcom/honeyspace/transition/anim/AnimationResult;->setAnimation(Landroid/animation/AnimatorSet;Landroid/content/Context;)V

    goto :goto_1

    :cond_4
    invoke-static/range {v16 .. v16}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    const-string v0, "windowAnimator"

    .line 29
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    invoke-static/range {v16 .. v16}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    move-object v1, v14

    .line 30
    invoke-static/range {v16 .. v16}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_8
    move-object v1, v14

    .line 31
    invoke-static/range {v16 .. v16}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_9
    :goto_1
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

.method public final setEndCallback(Lcom/honeyspace/transition/utils/RunnableList;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    return-void
.end method

.method public setInfo(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;)V
    .locals 3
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

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->targetView:Landroid/view/View;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getCornerRadius()F

    move-result p2

    iput p2, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->initialWindowRadius:F

    move-object p2, p1

    check-cast p2, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getThumbnailRects()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->thumbnailRect:Landroid/graphics/Rect;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getProgressCallback()Lum/c;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->setProgressCallback(Lum/c;)V

    if-eqz p3, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getEndCallback()Lum/a;

    move-result-object v0

    new-instance v2, Lcom/honeyspace/transition/delegate/d;

    invoke-direct {v2, v1, v0}, Lcom/honeyspace/transition/delegate/d;-><init>(ILum/a;)V

    invoke-virtual {p3, v2}, Lcom/honeyspace/transition/utils/RunnableList;->add(Ljava/lang/Runnable;)V

    :cond_0
    iput-object p3, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->isRealSnapshot()Z

    move-result p3

    iput-boolean p3, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->isRealSnapshot:Z

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getNeedContentsAnimation()Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->needContentsAnimation:Z

    invoke-virtual {p2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getSideLaunchAnimator()Landroid/animation/Animator;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->sideLaunchAnimator:Landroid/animation/Animator;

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

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->progressCallback:Lum/c;

    return-void
.end method

.method public final setTargetView(Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->targetView:Landroid/view/View;

    return-void
.end method
