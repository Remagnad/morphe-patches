.class public Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;
.super Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnHoverListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$InnerHandler;
    }
.end annotation


# static fields
.field private static final MSG_CHECK_FOR_LONG_PRESS:I = 0x2

.field private static final MSG_START_LONG_PRESS:I = 0x3

.field private static final MSG_TRIGGER_EXPAND:I = 0x1

.field private static final MSG_UPDATE_TRIGGER_VISIBILITY:I = 0x0

.field private static final SAFE_DEBUG:Z

.field private static final START_ANIMATION_APPEAR_MS:I = 0xc8

.field private static final START_ANIMATION_EXPANSION_MS:I = 0xe9

.field private static final TAG:Ljava/lang/String; = "Edge.TrayStateTrigger"

.field private static final TRIGGER_OPEN_THRESHOLD_TO_MAIN_SCREEN:I = 0x22

.field private static final UPDATE_TRIGGER_DELAY_MS:I = 0x64

.field private static final UPDATE_TRIGGER_DELAY_WHEN_COLLAPSED_MS:I = 0x1f4

.field private static final UPDATE_TRIGGER_DELAY_WHEN_ENTER_MS:I = 0xfa


# instance fields
.field private mActionDownDispatched:Z

.field private final mCurPosition:Landroid/graphics/PointF;

.field private final mGestureDetector:Landroid/view/GestureDetector;

.field private final mGestureListener:Landroid/view/GestureDetector$OnGestureListener;

.field private final mHandler:Landroid/os/Handler;

.field private mHasPerformedLongPress:Z

.field private mIsFlinged:Z

.field private mIsOverStartThreshold:Z

.field private mIsOverThreshold:Z

.field private mLastIsValidEvent:Z

.field private final mLauncherChecker:Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;

.field private final mLongPressPoint:Landroid/graphics/Point;

.field private final mRawTouchRegion:Landroid/graphics/Rect;

.field private mStartPosition:Landroid/graphics/PointF;

.field private mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

.field private final mTouchRegion:Landroid/graphics/Rect;

.field private mTriggerExpansionAnim:Landroid/animation/ValueAnimator;

.field private final mWindowRect:Landroid/graphics/Rect;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lhi/a;->P0()Z

    move-result v0

    sput-boolean v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->SAFE_DEBUG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mCurPosition:Landroid/graphics/PointF;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mWindowRect:Landroid/graphics/Rect;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsOverThreshold:Z

    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchRegion:Landroid/graphics/Rect;

    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mRawTouchRegion:Landroid/graphics/Rect;

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsFlinged:Z

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHasPerformedLongPress:Z

    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mLongPressPoint:Landroid/graphics/Point;

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mActionDownDispatched:Z

    new-instance p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$1;

    invoke-direct {p1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$1;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mGestureListener:Landroid/view/GestureDetector$OnGestureListener;

    new-instance p2, Landroid/view/GestureDetector;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-direct {p2, v0, p1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mGestureDetector:Landroid/view/GestureDetector;

    new-instance p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$InnerHandler;

    invoke-direct {p1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$InnerHandler;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHandler:Landroid/os/Handler;

    new-instance p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;

    invoke-direct {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mLauncherChecker:Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;

    return-void
.end method

.method private animTriggerExpansion(IZ)V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTriggerExpansionAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTriggerExpansionAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTriggerExpansionAnim:Landroid/animation/ValueAnimator;

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lk9/c;->P(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0, v1}, Lk9/c;->Q(Landroid/content/Context;I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v1

    iget v1, v1, Lhk/f;->c:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    const-string v3, "Edge.TrayStateTrigger"

    if-ne v1, v2, :cond_1

    const-string p1, "animTriggerExpansion : view is gone"

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_1
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eqz p2, :cond_2

    mul-int/2addr v0, p1

    :cond_2
    if-ne v1, v0, :cond_3

    const-string p0, "animTriggerExpansion : width is same "

    invoke-static {p0, v0, v3}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    return-void

    :cond_3
    const/4 p1, 0x2

    new-array p1, p1, [F

    const/4 p2, 0x0

    int-to-float v1, v1

    aput v1, p1, p2

    const/4 p2, 0x1

    int-to-float v0, v0

    aput v0, p1, p2

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTriggerExpansionAnim:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/samsung/app/honeyspace/edge/controller/traystate/g;

    invoke-direct {p2, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/g;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTriggerExpansionAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xe9

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTriggerExpansionAnim:Landroid/animation/ValueAnimator;

    sget-object p2, Lhk/u;->a:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTriggerExpansionAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private checkForLongClick(Landroid/view/MotionEvent;)V
    .locals 3

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->isLongClickPossible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lhi/a;->X0(ILandroid/view/View;)V

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHasPerformedLongPress:Z

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mLongPressPoint:Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Point;->set(II)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x1f4

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Long click is disabled "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lk9/c;->o0(Landroid/content/Context;)Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean p0, Lhi/a;->c:Z

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Edge.TrayStateTrigger"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private endPerformanceTrace()V
    .locals 3

    sget-boolean v0, Lxj/a;->x:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mActionDownDispatched:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TRACE BASE :"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mActionDownDispatched:Z

    invoke-static {}, Landroid/os/Trace;->endSection()V

    :cond_0
    return-void
.end method

.method private expandTrigger()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v3, 0x2

    invoke-virtual {p0, v1, v3, v0, v2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method private finishHandleDragView(Landroid/view/MotionEvent;)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getHanderDragView()Lbl/c;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getHanderDragView()Lbl/c;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v0, v1, p1}, Lbl/c;->a(II)V

    :cond_0
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->removeLongPressCallback()V

    return-void
.end method

.method private initActiveAreaPolicy(Landroid/view/MotionEvent;)V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getTranslationX()I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationX(F)V

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/LeftTouchFilter;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-direct {v0, v2, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/LeftTouchFilter;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getTranslationX()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationX(F)V

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/RightTouchFilter;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-direct {v0, v2, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/RightTouchFilter;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    :goto_0
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mStartPosition:Landroid/graphics/PointF;

    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-direct {v0, v2, p1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mPrevBlurBasePosition:Landroid/graphics/PointF;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mStartPosition:Landroid/graphics/PointF;

    invoke-virtual {p1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->setStartPosition(Landroid/graphics/PointF;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mPrevBlurBasePosition:Landroid/graphics/PointF;

    invoke-virtual {p1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->setPrevBlurBasePosition(Landroid/graphics/PointF;)V

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsOverThreshold:Z

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsFlinged:Z

    return-void
.end method

.method private injectTouch(Landroid/view/MotionEvent;)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getInjector()Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getInjector()Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->inject(Landroid/view/MotionEvent;)V

    :cond_0
    return-void
.end method

.method private injectionFinished()V
    .locals 2

    const-string v0, "Edge.TrayStateTrigger"

    const-string v1, "injecteion finished"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->animCollapseWindow(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mLauncherChecker:Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->reset()V

    return-void
.end method

.method private injectionStarted()V
    .locals 2

    const-string v0, "Edge.TrayStateTrigger"

    const-string v1, "injecteion started"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->requestTrayState(I)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->notifyPanelVisibilityChanged(I)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setCollapseWindow()V

    return-void
.end method

.method private isLongClickPossible()Z
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    const-string v1, "keyguard"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lk9/c;->o0(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_1

    sget-boolean p0, Lhi/a;->c:Z

    if-nez p0, :cond_1

    if-eqz v0, :cond_0

    invoke-static {v0}, Lhi/a;->N0(Landroid/app/KeyguardManager;)Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result p0

    if-nez p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isMovingHandleDragView()Z
    .locals 1

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHasPerformedLongPress:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getHanderDragView()Lbl/c;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isOpenByMouse(Landroid/view/MotionEvent;)Z
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getHanderDragView()Lbl/c;

    move-result-object p1

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsOverThreshold:Z

    if-nez p1, :cond_0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsFlinged:Z

    if-nez p0, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method

.method private isOverOpenThreshold(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsOverStartThreshold:Z

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mStartPosition:Landroid/graphics/PointF;

    iget p0, p0, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 p1, 0x42080000    # 34.0f

    cmpl-float p0, p0, p1

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isTouchInject(Landroid/view/MotionEvent;)Z
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->isValidEvent()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mLauncherChecker:Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->isLauncher(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->removeLongPressCallback()V

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->injectTouch(Landroid/view/MotionEvent;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->injectionFinished()V

    :goto_0
    return v0

    :cond_2
    return v1
.end method

.method public static synthetic j(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->lambda$setTriggerClickListener$2(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic k(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->lambda$animTriggerExpansion$0(Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static synthetic l(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->lambda$setTriggerClickListener$1(Landroid/view/View;)V

    return-void
.end method

.method private synthetic lambda$animTriggerExpansion$0(Landroid/animation/ValueAnimator;)V
    .locals 1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    float-to-int p1, p1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private synthetic lambda$requestSystemKeyEvent$3(Z)V
    .locals 1

    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->requestSystemKeyEvent(IZ)V

    const/16 v0, 0xbb

    invoke-virtual {p0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->requestSystemKeyEvent(IZ)V

    return-void
.end method

.method private synthetic lambda$setTriggerClickListener$1(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->openTrayInAccessibility()V

    return-void
.end method

.method private synthetic lambda$setTriggerClickListener$2(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/16 p1, 0x42

    if-ne p2, p1, :cond_0

    const/4 p1, 0x1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p1, p2, :cond_0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->openTrayInAccessibility()V

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic m(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->lambda$requestSystemKeyEvent$3(Z)V

    return-void
.end method

.method public static bridge synthetic n(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHasPerformedLongPress:Z

    return p0
.end method

.method public static bridge synthetic o(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsOverStartThreshold:Z

    return p0
.end method

.method private openTrayInAccessibility()V
    .locals 2

    const-string v0, "Edge.TrayStateTrigger"

    const-string v1, "Accessibility on"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhi/a;->l1(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->updateFullScreenWindow()V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->animExtendWindow()V

    return-void
.end method

.method public static bridge synthetic p(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mLongPressPoint:Landroid/graphics/Point;

    return-object p0
.end method

.method private performLongClick()V
    .locals 6

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mWindowRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mWindowRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mCurPosition:Landroid/graphics/PointF;

    iget v2, v1, Landroid/graphics/PointF;->x:F

    float-to-int v2, v2

    iget v1, v1, Landroid/graphics/PointF;->y:F

    float-to-int v1, v1

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHasPerformedLongPress:Z

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerContainer()Lel/b;

    move-result-object v1

    const v3, 0x7f0a0626

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getDragContainer()Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindowParam()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    const/4 v4, -0x1

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    iget v0, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v0, v0, -0x3

    const v5, -0x20001

    and-int/2addr v0, v5

    or-int/2addr v0, v2

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    invoke-interface {v1, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->requestUpdateWindowParam(Landroid/view/WindowManager$LayoutParams;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lhi/a;->l1(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Long click is disabled "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchRegion:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mWindowRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Edge.TrayStateTrigger"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private processActionMove(Landroid/view/MotionEvent;)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    iget-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsOverThreshold:Z

    invoke-virtual {v0, p1, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->onMove(Landroid/view/MotionEvent;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsOverThreshold:Z

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mCurPosition:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->isValidEvent()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mLauncherChecker:Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->isLauncher(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mRawTouchRegion:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->injectTouch(Landroid/view/MotionEvent;)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->removeLongPressCallback()V

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mLastIsValidEvent:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mLastIsValidEvent:Z

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->injectionStarted()V

    :cond_0
    return-void
.end method

.method private processHoverEvent(Landroid/view/MotionEvent;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/16 v0, 0x9

    if-eq p1, v0, :cond_1

    const/16 v0, 0xa

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->collapseTrigger()V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->setTooltipDirection()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->expandTrigger()V

    :goto_0
    return-void
.end method

.method private processTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_9

    const/4 v3, 0x2

    if-eq v0, v2, :cond_4

    if-eq v0, v3, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    goto/16 :goto_3

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    if-nez v0, :cond_1

    return v1

    :cond_1
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->isMovingHandleDragView()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getHanderDragView()Lbl/c;

    move-result-object p0

    invoke-virtual {p0, p1}, Lbl/c;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    goto/16 :goto_3

    :cond_2
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->isOverOpenThreshold(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->startOpenTray()V

    :cond_3
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    if-eqz v0, :cond_f

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->processActionMove(Landroid/view/MotionEvent;)V

    goto/16 :goto_3

    :cond_4
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->finishHandleDragView(Landroid/view/MotionEvent;)V

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mLastIsValidEvent:Z

    if-nez p1, :cond_5

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->resetTouch()V

    goto/16 :goto_3

    :cond_5
    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsOverThreshold:Z

    if-nez p1, :cond_6

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsFlinged:Z

    if-eqz p1, :cond_8

    :cond_6
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getHanderDragView()Lbl/c;

    move-result-object p1

    if-nez p1, :cond_8

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsFlinged:Z

    if-eqz p1, :cond_7

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->updateFullScreenWindow()V

    :cond_7
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->animExtendWindow()V

    goto :goto_0

    :cond_8
    invoke-virtual {p0, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->notifyPanelVisibilityChanged(I)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->animCollapseWindow()V

    :goto_0
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->resetTouch()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object p0

    invoke-static {v2, p0}, Lhi/a;->X0(ILandroid/view/View;)V

    goto :goto_3

    :cond_9
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->collapseTrigger()V

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->checkForLongClick(Landroid/view/MotionEvent;)V

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->initActiveAreaPolicy(Landroid/view/MotionEvent;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    invoke-virtual {v0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->setValidEvent(Z)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getInjector()Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getInjector()Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->setDownEvent(Landroid/view/MotionEvent;)V

    :cond_a
    iput-boolean v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mLastIsValidEvent:Z

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsOverStartThreshold:Z

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    invoke-virtual {p1, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->setIsOverStartThreshold(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lhi/a;->l1(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mLauncherChecker:Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->setResumedCn(Landroid/content/Context;)V

    sget-object p1, Luh/a;->i:Lbk/a;

    if-nez p1, :cond_b

    new-instance p1, Lbk/a;

    const/16 v0, 0xd

    invoke-direct {p1, v0}, Lbk/a;-><init>(I)V

    sput-object p1, Luh/a;->i:Lbk/a;

    :cond_b
    sget-object p1, Luh/a;->i:Lbk/a;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Lhi/a;->E(Landroid/content/Context;)Lcom/samsung/android/cocktailbar/SemCocktailBarManager;

    move-result-object p0

    if-nez p0, :cond_c

    goto :goto_1

    :cond_c
    const-string v0, "getSystemBarAppearance"

    invoke-virtual {p1, p0, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_d

    :goto_1
    move p0, v1

    goto :goto_2

    :cond_d
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :goto_2
    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_e

    move v1, v2

    :cond_e
    sput-boolean v1, Lhi/a;->d:Z

    :cond_f
    :goto_3
    return v2
.end method

.method public static bridge synthetic q(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    return-object p0
.end method

.method public static bridge synthetic r(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->animTriggerExpansion(IZ)V

    return-void
.end method

.method private removeLongPressCallback()V
    .locals 2

    sget-boolean v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->SAFE_DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "Edge.TrayStateTrigger"

    const-string v1, "removeLongPressCallback"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHasPerformedLongPress:Z

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getHanderDragView()Lbl/c;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getHanderDragView()Lbl/c;

    move-result-object p0

    invoke-virtual {p0}, Lbl/c;->b()V

    :cond_1
    return-void
.end method

.method private requestSystemKeyEvent(Z)V
    .locals 3

    sget-object v0, Lhk/q;->b:Lhk/v;

    new-instance v1, Lxd/i0;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2, p0}, Lxd/i0;-><init>(ZILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lhk/v;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private resetTouch()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsOverThreshold:Z

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mLauncherChecker:Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->reset()V

    return-void
.end method

.method public static bridge synthetic s(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->performLongClick()V

    return-void
.end method

.method private sendEdgeOpenedBr()V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.app.honeyspace.edge.EDGE_OPENED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    const-string v1, "com.samsung.android.app.cocktailbarservice.permission.EDGE_HANDLER_STATE"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method private setTooltipDirection()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->semGetHoverPopup(Z)Lcom/samsung/android/widget/SemHoverPopupWindow;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070b3f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result p0

    const/4 v3, 0x0

    if-ne p0, v1, :cond_1

    const/16 p0, 0x313

    invoke-virtual {v0, p0}, Lcom/samsung/android/widget/SemHoverPopupWindow;->setGravity(I)V

    neg-int p0, v2

    invoke-virtual {v0, p0, v3}, Lcom/samsung/android/widget/SemHoverPopupWindow;->setOffset(II)V

    goto :goto_0

    :cond_1
    const/16 p0, 0x515

    invoke-virtual {v0, p0}, Lcom/samsung/android/widget/SemHoverPopupWindow;->setGravity(I)V

    invoke-virtual {v0, v2, v3}, Lcom/samsung/android/widget/SemHoverPopupWindow;->setOffset(II)V

    :goto_0
    return-void
.end method

.method private showTriggerView()V
    .locals 3

    const-string v0, "Edge.TrayStateTrigger"

    const-string v1, "showTriggerView"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerContainer()Lel/b;

    move-result-object v0

    const v2, 0x7f0a0626

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPrevState()I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->animTriggerAppear()V

    :cond_0
    sput-boolean v1, Lhk/j;->c:Z

    return-void
.end method

.method private startOpenTray()V
    .locals 2

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->acquireCpuBooster()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->removeLongPressCallback()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->updateFullScreenWindow()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->setCocktailBarWindowType(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->notifyPanelVisibilityChanged(I)V

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsOverStartThreshold:Z

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->setIsOverStartThreshold(Z)V

    :cond_0
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->sendEdgeOpenedBr()V

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->requestSystemKeyEvent(Z)V

    return-void
.end method

.method private startPerformanceTrace()V
    .locals 1

    sget-boolean v0, Lxj/a;->x:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mActionDownDispatched:Z

    :cond_0
    return-void
.end method

.method public static bridge synthetic t(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->showTriggerView()V

    return-void
.end method

.method private updateFullScreenWindow()V
    .locals 5

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->putInputRect(Landroid/graphics/Rect;I)V

    const/4 v0, 0x1

    sput-boolean v0, Lhk/j;->c:Z

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v1

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerContainer()Lel/b;

    move-result-object v1

    const v4, 0x7f0a0626

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->setMarginSettingView()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->a()V

    :goto_0
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-le v1, v0, :cond_1

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getOutTouchView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getDragContainer()Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindowParam()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lhi/a;->A(Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;Landroid/view/Window;)V

    invoke-interface {v1, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->requestUpdateWindowParam(Landroid/view/WindowManager$LayoutParams;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->updateBlurBackground(Z)V

    return-void
.end method

.method private updateRawTouchRegion(II)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchRegion:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->right:I

    iget v0, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mRawTouchRegion:Landroid/graphics/Rect;

    iput p1, v0, Landroid/graphics/Rect;->top:I

    add-int/2addr p1, p2

    iput p1, v0, Landroid/graphics/Rect;->bottom:I

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchRegion:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lhi/a;->J(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr p1, v1

    :goto_0
    iput p1, v0, Landroid/graphics/Rect;->left:I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mRawTouchRegion:Landroid/graphics/Rect;

    iget p1, p0, Landroid/graphics/Rect;->left:I

    add-int/2addr p1, v1

    iput p1, p0, Landroid/graphics/Rect;->right:I

    return-void
.end method

.method private updateTouchRegion()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchRegion:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->setEmpty()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchRegion:Landroid/graphics/Rect;

    const/4 v1, 0x0

    iput v1, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->getTriggerSizeOfPixel()I

    move-result v2

    add-int/2addr v2, v1

    iput v2, v0, Landroid/graphics/Rect;->bottom:I

    sget-boolean v0, Lxj/a;->o:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lxj/a;->q:Z

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object v0

    iget-boolean v0, v0, Lhk/a;->b:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchRegion:Landroid/graphics/Rect;

    const/4 v2, 0x1

    iput v2, v0, Landroid/graphics/Rect;->left:I

    sget v3, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_WINDOW_SIZE_TRIGGER:I

    add-int/2addr v3, v2

    sub-int/2addr v3, v2

    iput v3, v0, Landroid/graphics/Rect;->right:I

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchRegion:Landroid/graphics/Rect;

    iput v1, v0, Landroid/graphics/Rect;->left:I

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchRegion:Landroid/graphics/Rect;

    sget v2, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_WINDOW_SIZE_TRIGGER:I

    sget v3, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_TOUCH_SIZE_TRIGGER:I

    sub-int/2addr v2, v3

    iput v2, v0, Landroid/graphics/Rect;->left:I

    :goto_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchRegion:Landroid/graphics/Rect;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    sget v3, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_TOUCH_SIZE_TRIGGER:I

    add-int/2addr v2, v3

    iput v2, v0, Landroid/graphics/Rect;->right:I

    :goto_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mTouchRegion:Landroid/graphics/Rect;

    invoke-interface {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->putInputRect(Landroid/graphics/Rect;I)V

    return-void
.end method

.method private updateTriggerView()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->getTriggerSizeOfPixel()I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lk9/c;->P(Landroid/content/Context;)I

    move-result v3

    invoke-static {v2, v3}, Lk9/c;->Q(Landroid/content/Context;I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v3

    iget v3, v3, Lhk/f;->c:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lhk/t;->a(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;->setHandlerColor(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerTransparency()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;->setHandlerAlpha(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lk9/c;->P(Landroid/content/Context;)I

    move-result p0

    const/4 v1, 0x1

    if-ne v1, p0, :cond_0

    iget-object p0, v0, Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;->e:Landroid/widget/ImageView;

    const v1, 0x7f0800f4

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object p0, v0, Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;->h:Landroid/widget/ImageView;

    const v1, 0x7f0800f5

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v1, p0, :cond_1

    iget-object p0, v0, Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;->e:Landroid/widget/ImageView;

    const v1, 0x7f0800f7

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object p0, v0, Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;->h:Landroid/widget/ImageView;

    const v1, 0x7f0800f8

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :cond_1
    iget-object p0, v0, Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;->e:Landroid/widget/ImageView;

    const v1, 0x7f0800f9

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object p0, v0, Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;->h:Landroid/widget/ImageView;

    const v1, 0x7f0800fa

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_0
    iget-object p0, v0, Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;->e:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    iget v0, v0, Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;->i:I

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method private updateTriggerVisibility(I)V
    .locals 4

    const-string v0, "updateTriggerVisibility: delay="

    const-string v1, "Edge.TrayStateTrigger"

    invoke-static {v0, p1, v1}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHandler:Landroid/os/Handler;

    int-to-long v2, p1

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method private updateViewVisibility()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->a()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getOutTouchView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getDragContainer()Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public animTriggerAppear()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result v1

    if-nez v1, :cond_0

    neg-float v0, v0

    :cond_0
    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-nez v2, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lk9/c;->P(Landroid/content/Context;)I

    move-result v2

    invoke-static {v0, v2}, Lk9/c;->Q(Landroid/content/Context;I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v2

    iget v2, v2, Lhk/f;->c:F

    mul-float/2addr v0, v2

    float-to-int v0, v0

    int-to-float v0, v0

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result v2

    if-nez v2, :cond_1

    neg-float v0, v0

    :cond_1
    new-instance v2, Landroid/view/animation/AnimationSet;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    new-instance v3, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v3, v0, v1, v1, v1}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    const-wide/16 v0, 0xc8

    invoke-virtual {v3, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v2, v3}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    sget-object v0, Lhk/u;->c:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v2, v0}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public collapseTrigger()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHandler:Landroid/os/Handler;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public dispatchTouch(Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->startPerformanceTrace()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object v0

    iget-boolean v0, v0, Lhk/a;->c:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->openTrayInAccessibility()V

    return v1

    :cond_0
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->endPerformanceTrace()V

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->isTouchInject(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getAnimationType()I

    move-result v0

    if-eq v0, v1, :cond_5

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getAnimationType()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getHanderDragView()Lbl/c;

    move-result-object v0

    if-nez v0, :cond_3

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mIsFlinged:Z

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->removeLongPressCallback()V

    :cond_3
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->isOpenByMouse(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->openTrayInAccessibility()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->removeLongPressCallback()V

    return v1

    :cond_4
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->processTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_5
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "AnimationType "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getAnimationType()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Edge.TrayStateTrigger"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public getTriggerSizeOfPixel()I
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerSize()F

    move-result p0

    invoke-static {v0, p0}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method public getUiState()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onCloseTray()Z
    .locals 2

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getAnimationType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    sput-boolean v1, Lhk/j;->b:Z

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->animCollapseWindow()V

    :cond_0
    return v1
.end method

.method public onEnterState()V
    .locals 5

    const/4 v0, 0x1

    sput-boolean v0, Lhk/j;->b:Z

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->removeLongPressCallback()V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->onUpdateVisible()V

    sget-boolean v1, Lhk/j;->i:Z

    if-eqz v1, :cond_0

    const/16 v1, 0x1f4

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindowParam()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    if-nez v3, :cond_1

    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    if-nez v3, :cond_1

    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    if-ne v1, v4, :cond_1

    move v1, v0

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    if-eqz v1, :cond_2

    const/16 v1, 0xfa

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->updateTriggerVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->setCocktailBarWindowType(I)V

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->notifyPanelVisibilityChanged(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->setForegroundServiceStart(Z)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->setTriggerClickListener()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object p0

    invoke-static {v0, p0}, Lhi/a;->X0(ILandroid/view/View;)V

    return-void
.end method

.method public onExitState()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerContainer()Lel/b;

    move-result-object v0

    const v3, 0x7f0a0626

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerContainer()Lel/b;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->removeLongPressCallback()V

    invoke-direct {p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->requestSystemKeyEvent(Z)V

    return-void
.end method

.method public onHover(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0a0625

    if-ne p1, v0, :cond_0

    invoke-direct {p0, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->processHoverEvent(Landroid/view/MotionEvent;)V

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onUpdateVisible()V
    .locals 12

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->updateTouchRegion()V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->getTriggerSizeOfPixel()I

    move-result v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerPosition()F

    move-result v2

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerSize()F

    move-result v3

    invoke-static {v1, v2, v3}, Lk9/c;->f0(Landroid/content/Context;FF)I

    move-result v1

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindowParam()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    sget v3, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_WINDOW_SIZE_TRIGGER:I

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result v4

    invoke-static {v2, v3, v0, v1, v4}, Lhi/a;->X(Landroid/view/WindowManager$LayoutParams;IIII)V

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v3, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->requestUpdateWindowParam(Landroid/view/WindowManager$LayoutParams;)V

    invoke-direct {p0, v1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->updateRawTouchRegion(II)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->updateViewVisibility()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->updateTriggerView()V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v5}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result v5

    invoke-virtual {v3}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Display;->getRotation()I

    move-result v7

    new-instance v8, Landroid/util/DisplayMetrics;

    invoke-direct {v8}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-virtual {v6, v8}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/2addr v4, v2

    const/4 v6, 0x1

    const/4 v9, 0x2

    if-eq v7, v9, :cond_2

    const/4 v10, 0x3

    if-ne v7, v10, :cond_0

    goto :goto_0

    :cond_0
    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    move v6, v9

    goto :goto_1

    :cond_2
    :goto_0
    iget v7, v8, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int v4, v7, v4

    sub-int v2, v7, v2

    if-nez v5, :cond_3

    move v6, v9

    :cond_3
    move v11, v4

    move v4, v2

    move v2, v11

    :goto_1
    invoke-static {v2, v3, v4, v6}, Ltm/a;->B(ILandroid/content/Context;II)Landroid/os/Bundle;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->setDeadzoneHoleData(Landroid/os/Bundle;)V

    sget v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_WINDOW_SIZE_TRIGGER:I

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v2, v1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setExclusionRect(IIII)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->updateBlurAlpha(F)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->updateBlurBackground(Z)V

    return-void
.end method

.method public requestShowTriggerView()V
    .locals 2

    const-string v0, "Edge.TrayStateTrigger"

    const-string v1, "requestShowTriggerView"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lhk/j;->i:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x1f4

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->updateTriggerVisibility(I)V

    const/4 p0, 0x0

    sput-boolean p0, Lhk/j;->i:Z

    goto :goto_0

    :cond_0
    const/16 v0, 0x64

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->updateTriggerVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setTriggerClickListener()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object v0

    iget-boolean v0, v0, Lhk/a;->b:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object v0

    iget-boolean v0, v0, Lhk/a;->c:Z

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerContainer()Lel/b;

    move-result-object v0

    const v1, 0x7f0a0626

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/c;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/h;

    invoke-direct {v1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/h;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_1
    return-void
.end method
