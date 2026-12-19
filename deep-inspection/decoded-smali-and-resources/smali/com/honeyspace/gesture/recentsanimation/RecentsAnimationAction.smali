.class public interface abstract Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract appearTaskListView()V
.end method

.method public abstract backToHomeActivity()V
.end method

.method public abstract cancel()V
.end method

.method public abstract finish()V
.end method

.method public abstract finishOnLockScreen(Z)V
.end method

.method public abstract getSwipeUpThresholdPassed()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end method

.method public abstract hideLeashOverlayTarget()V
.end method

.method public abstract launchOnRecentStarted(Lum/a;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation
.end method

.method public abstract launchOnStart(Lum/c;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation
.end method

.method public abstract launchOnStarted(Lum/a;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation
.end method

.method public abstract move(Lcom/honeyspace/sdk/source/entity/LeashTask;)V
.end method

.method public abstract repeatOnCancel(Lum/a;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation
.end method

.method public abstract repeatOnFinish(Lum/a;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation
.end method

.method public abstract repeatOnTopDrawUpdate(Lum/c;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation
.end method

.method public abstract runOnScreenshotTaskFinish(Lum/e;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            ")V"
        }
    .end annotation
.end method

.method public abstract screenshotTasks(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract start(ILandroid/graphics/Point;Z)V
.end method

.method public abstract startHomeQuickSwitchAnimation(FZ)V
.end method

.method public abstract startHomeScreen()V
.end method

.method public abstract startRecentsActivity()V
.end method

.method public abstract startRecentsScreen()V
.end method

.method public abstract wallpaperAnimatorStart()V
.end method
