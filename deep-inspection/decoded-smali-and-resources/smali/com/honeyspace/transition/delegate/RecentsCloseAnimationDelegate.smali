.class public final Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;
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
.field private final contentsAnimator$delegate:Ljava/util/Map;

.field private endCallback:Lcom/honeyspace/transition/utils/RunnableList;

.field private needContentsAnimation:Z

.field private final screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

.field private final tag:Ljava/lang/String;

.field private targetView:Landroid/view/View;

.field public type:Lcom/honeyspace/sdk/transition/ShellTransition$Type;


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x1

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/s;

    const-string v2, "contentsAnimator"

    const-string v3, "getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;"

    const-class v4, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;

    const/4 v5, 0x0

    invoke-direct {v1, v4, v2, v3, v5}, Lkotlin/jvm/internal/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object v2, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aput-object v1, v0, v5

    sput-object v0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->$$delegatedProperties:[Lbn/o;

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

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    const-string p1, "RecentsCloseAnimationDelegate"

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->tag:Ljava/lang/String;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->contentsAnimator$delegate:Ljava/util/Map;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->needContentsAnimation:Z

    return-void
.end method

.method public static final synthetic access$getEndCallback$p(Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;)Lcom/honeyspace/transition/utils/RunnableList;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    return-object p0
.end method

.method public static final synthetic access$getNeedContentsAnimation$p(Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->needContentsAnimation:Z

    return p0
.end method

.method private final getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->contentsAnimator$delegate:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/anim/ContentsAnimator;

    return-object p0
.end method


# virtual methods
.method public destroy()V
    .locals 1

    const-string v0, "destroy"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->targetView:Landroid/view/View;

    return-void
.end method

.method public endAnimation()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->endAnimation(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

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

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTargetView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->targetView:Landroid/view/View;

    return-object p0
.end method

.method public final getType()Lcom/honeyspace/sdk/transition/ShellTransition$Type;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->type:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "type"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public onAnimationCancelled()V
    .locals 1

    const-string v0, "onAnimationCancelled"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->onAnimationCancelled(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/RunnableList;->executeAllAndDestroy()V

    :cond_0
    return-void
.end method

.method public bridge synthetic onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V
    .locals 0

    .line 1
    check-cast p5, Lcom/honeyspace/transition/anim/AnimationResult;

    invoke-virtual/range {p0 .. p5}, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V

    return-void
.end method

.method public onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V
    .locals 10

    .line 2
    iget-object p1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->targetView:Landroid/view/View;

    if-nez p1, :cond_2

    const-string p1, "targetView is null"

    .line 3
    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p5, :cond_0

    const/4 p1, 0x0

    .line 4
    invoke-virtual {p5, p1, p1}, Lcom/honeyspace/transition/anim/AnimationResult;->setAnimation(Landroid/animation/AnimatorSet;Landroid/content/Context;)V

    .line 5
    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->getType()Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    move-result-object p1

    sget-object p2, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->RECENTS_CLOSE:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    if-ne p1, p2, :cond_1

    .line 6
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/RunnableList;->executeAllAndDestroy()V

    :cond_1
    return-void

    .line 7
    :cond_2
    new-instance v0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    const/4 v1, 0x0

    invoke-direct {v0, p2, p3, p4, v1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;-><init>([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;I)V

    .line 8
    new-instance p2, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    iget-object p3, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->targetView:Landroid/view/View;

    invoke-static {p3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-direct {p2, p3}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    .line 9
    invoke-virtual {v0, p2}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->addReleaseCheck(Lcom/honeyspace/transition/utils/ReleaseCheck;)V

    .line 10
    iget-object p2, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object p3, Lcom/honeyspace/sdk/HoneyScreen$Name;->RECENTS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    invoke-interface {p2, p3}, Lcom/honeyspace/sdk/HoneyScreenManager;->getScreen(Lcom/honeyspace/sdk/HoneyScreen$Name;)Lcom/honeyspace/sdk/HoneyScreen;

    move-result-object p2

    .line 11
    sget-object p3, Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;->INSTANCE:Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;

    .line 12
    iget-object p4, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    .line 13
    iget-boolean v1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->needContentsAnimation:Z

    .line 14
    invoke-virtual {p3, v0, p4, v1}, Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;->createLeashAnimator(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;Lcom/honeyspace/sdk/HoneyScreenManager;Z)Landroid/animation/ValueAnimator;

    move-result-object p3

    .line 15
    new-instance p4, Landroid/animation/AnimatorSet;

    invoke-direct {p4}, Landroid/animation/AnimatorSet;-><init>()V

    .line 16
    new-instance v1, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate$onAnimationStart$1$1;

    invoke-direct {v1, p0, p2, v0}, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate$onAnimationStart$1$1;-><init>(Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)V

    invoke-virtual {p4, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 17
    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;

    move-result-object v2

    .line 18
    iget-object v3, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    .line 19
    sget-object v4, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppClose:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    .line 20
    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide v5

    const/4 v7, 0x0

    const/16 v8, 0x8

    const/4 v9, 0x0

    .line 21
    invoke-static/range {v2 .. v9}, Lcom/honeyspace/transition/anim/ContentsAnimator;->create$default(Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;JLandroid/animation/AnimatorSet;ILjava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p0

    .line 22
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    .line 23
    invoke-virtual {p4, p3}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    if-eqz p5, :cond_3

    .line 24
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p5, p4, p0}, Lcom/honeyspace/transition/anim/AnimationResult;->setAnimation(Landroid/animation/AnimatorSet;Landroid/content/Context;)V

    :cond_3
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

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getType()Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->targetView:Landroid/view/View;

    iput-object p3, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->endCallback:Lcom/honeyspace/transition/utils/RunnableList;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getNeedContentsAnimation()Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->needContentsAnimation:Z

    return-void
.end method

.method public final setTargetView(Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->targetView:Landroid/view/View;

    return-void
.end method

.method public final setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->type:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    return-void
.end method
