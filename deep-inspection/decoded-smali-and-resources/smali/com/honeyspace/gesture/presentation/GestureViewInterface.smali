.class public interface abstract Lcom/honeyspace/gesture/presentation/GestureViewInterface;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/presentation/GestureViewInterface$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract addViewList(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract animateToRecentViewPositions(Lcom/honeyspace/sdk/source/entity/TaskViewInfo;)V
.end method

.method public abstract clear()V
.end method

.method public abstract disappearTaskListWithAnimation()V
.end method

.method public abstract getTargetTaskRecyclerViewPosition()I
.end method

.method public abstract isCreatedFromHome()Z
.end method

.method public abstract isTaskListAppeared()Z
.end method

.method public abstract move(Landroid/view/MotionEvent;Landroid/graphics/Rect;Z)V
.end method

.method public abstract onActionDownEvent(Landroid/view/MotionEvent;)V
.end method

.method public abstract onStartQuickSwitchLaunchTask(FLandroid/view/MotionEvent;)V
.end method

.method public abstract onStartQuickSwitchWithThreeFinger(Z)V
.end method

.method public abstract requestAppearTaskList(ZLandroid/view/MotionEvent;)V
.end method
