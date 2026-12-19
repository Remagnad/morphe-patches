.class public interface abstract Lcom/honeyspace/ui/common/touch/TouchController;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/touch/TouchController$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract clearTouchOperation()V
.end method

.method public abstract isScrollableItemTouch(Landroid/graphics/PointF;)Z
.end method

.method public abstract isTouchOperation()Z
.end method

.method public abstract onControllerInterceptTouchEvent(Landroid/view/MotionEvent;)Z
.end method

.method public abstract onControllerTouchEvent(Landroid/view/MotionEvent;)Z
.end method
