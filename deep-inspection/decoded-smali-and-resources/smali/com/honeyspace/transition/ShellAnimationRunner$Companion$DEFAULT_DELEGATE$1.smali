.class public final Lcom/honeyspace/transition/ShellAnimationRunner$Companion$DEFAULT_DELEGATE$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/ShellAnimationRunner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->destroy(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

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

.method public onAnimationCancelled()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->onAnimationCancelled(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
.end method

.method public bridge synthetic onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V
    .locals 0

    .line 1
    check-cast p5, Lcom/honeyspace/transition/anim/AnimationResult;

    invoke-virtual/range {p0 .. p5}, Lcom/honeyspace/transition/ShellAnimationRunner$Companion$DEFAULT_DELEGATE$1;->onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V

    return-void
.end method

.method public onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V
    .locals 0

    const-string p0, "ShellAnimationRunner"

    const-string p1, "DEFAULT_DELEGATE, onAnimationStart"

    .line 2
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p5, :cond_0

    const/4 p0, 0x0

    .line 3
    invoke-virtual {p5, p0, p0}, Lcom/honeyspace/transition/anim/AnimationResult;->setAnimation(Landroid/animation/AnimatorSet;Landroid/content/Context;)V

    :cond_0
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

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->setInfo(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;)V

    return-void
.end method
