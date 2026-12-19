.class public interface abstract Lcom/honeyspace/ui/common/gesture/GestureTouchEventTracker;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract getEventForHomeInGestureTransition()Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Landroid/view/MotionEvent;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getEventForRecentInGestureArea()Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Landroid/view/MotionEvent;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getEventForRecentInGestureTransition()Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Landroid/view/MotionEvent;",
            ">;"
        }
    .end annotation
.end method
