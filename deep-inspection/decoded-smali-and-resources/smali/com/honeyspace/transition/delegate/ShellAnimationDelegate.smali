.class public interface abstract Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/animation/RemoteAnimationDelegate;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/android/systemui/animation/RemoteAnimationDelegate<",
        "Lcom/honeyspace/transition/anim/AnimationResult;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract destroy()V
.end method

.method public abstract endAnimation()V
.end method

.method public abstract getComponentName()Landroid/content/ComponentName;
.end method

.method public abstract getCornerRadius()F
.end method

.method public abstract getCurrentRect()Landroid/graphics/RectF;
.end method

.method public abstract getCurrentShellAnimator(Ljava/util/Map;)Landroid/animation/AnimatorSet;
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
.end method

.method public abstract getCurrentShellAnimator([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZ)Landroid/animation/AnimatorSet;
.end method

.method public abstract getLaunchId()I
.end method

.method public abstract getPipTransaction()Landroid/window/PictureInPictureSurfaceTransaction;
.end method

.method public abstract getProgress()Lmm/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lmm/f;"
        }
    .end annotation
.end method

.method public abstract onAnimationCancelled()V
.end method

.method public abstract onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V
.end method

.method public abstract playAppEnterCancelRunnable()V
.end method

.method public abstract playTransferCallback()V
.end method

.method public abstract setCancelAnimationDelegate(Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;)V
.end method

.method public abstract setInfo(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;)V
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
.end method
