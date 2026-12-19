.class public interface abstract Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract gotoHome()V
.end method

.method public abstract hideLeashOverlayTarget()V
.end method

.method public abstract homeFadeOutProgress(F)V
.end method

.method public abstract onCenterMostTaskViewChanged(II)V
.end method

.method public abstract onFinishAnimatingToRecents()V
.end method

.method public abstract onLeashTaskMove(Lcom/honeyspace/sdk/source/entity/LeashTask;)V
.end method

.method public abstract onStartAnimatingToRecents()V
.end method

.method public abstract removeOverlayWindow()V
.end method

.method public abstract requestFinishRecentsAnimation()V
.end method

.method public abstract screenshotTaskToRecents(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/shared/recents/model/Task;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract sendPreloadThumbnailDataToRecent(Lcom/honeyspace/sdk/source/entity/ScreenshotTask;)V
.end method

.method public abstract setHideLeashOverlayTargetCallback(Lum/a;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation
.end method
