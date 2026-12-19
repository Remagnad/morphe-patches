.class public final Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final context:Landroid/content/Context;

.field private gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

.field private final launchTaskHelper:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

.field private rootView:Landroid/widget/FrameLayout;

.field private final tag:Ljava/lang/String;

.field private final topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

.field private final windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "launchTaskHelper"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "topTaskUseCase"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->launchTaskHelper:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    iput-object p3, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    const-string p2, "LeashOverlayWindowImpl"

    iput-object p2, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->tag:Ljava/lang/String;

    const-class p2, Landroid/view/WindowManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "context.getSystemService\u2026indowManager::class.java)"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->windowManager:Landroid/view/WindowManager;

    return-void
.end method

.method public static final synthetic access$getGestureView$p(Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;)Lcom/honeyspace/gesture/presentation/GestureViewInterface;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    return-object p0
.end method

.method public static synthetic createAndAddGestureView$default(Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;Landroid/graphics/Point;ILandroid/graphics/RectF;ZZZLjava/util/List;Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;ZLandroid/view/MotionEvent;Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;ILjava/lang/Object;)V
    .locals 14

    move/from16 v0, p12

    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    move v11, v1

    goto :goto_0

    :cond_0
    move/from16 v11, p9

    :goto_0
    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    move-object v12, v0

    goto :goto_1

    :cond_1
    move-object/from16 v12, p10

    :goto_1
    move-object v2, p0

    move-object v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v13, p11

    invoke-virtual/range {v2 .. v13}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->createAndAddGestureView(Landroid/graphics/Point;ILandroid/graphics/RectF;ZZZLjava/util/List;Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;ZLandroid/view/MotionEvent;Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)V

    return-void
.end method

.method private final createWindowContext()Landroid/content/Context;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->context:Landroid/content/Context;

    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->context:Landroid/content/Context;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "context.createWindowCont\u2026           null\n        )"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static synthetic getOverlayWindowParams$default(Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;IIILjava/lang/Object;)Landroid/view/WindowManager$LayoutParams;
    .locals 1

    and-int/lit8 p4, p3, 0x1

    const/4 v0, -0x1

    if-eqz p4, :cond_0

    move p1, v0

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    move p2, v0

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->getOverlayWindowParams(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final addGestureTaskOverlay()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->rootView:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "addGestureTaskOverlay"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->createWindowContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl$addGestureTaskOverlay$2;

    invoke-direct {v1, p0, v0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl$addGestureTaskOverlay$2;-><init>(Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->rootView:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    iget-object v0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->rootView:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v2}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->getOverlayWindowParams(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_1
    const-string p0, "rootView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public addOverlayWindow(III)V
    .locals 0

    return-void
.end method

.method public final animateToRecentViewPositions(Lcom/honeyspace/sdk/source/entity/TaskViewInfo;)V
    .locals 2

    const-string v0, "taskViewInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-nez v0, :cond_0

    const-string v0, "Gesture overlayWindow already detached from window. doOnEnd Recents enter Anim"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getRecentEnterAnimation()Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->getRecentEnterAnimator()Landroid/animation/Animator;

    move-result-object p0

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    invoke-virtual {p0}, Landroid/animation/Animator;->start()V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->animateToRecentViewPositions(Lcom/honeyspace/sdk/source/entity/TaskViewInfo;)V

    :cond_1
    return-void
.end method

.method public final appearTaskList(Z)V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->requestAppearTaskList(ZLandroid/view/MotionEvent;)V

    :cond_0
    return-void
.end method

.method public final createAndAddGestureView(Landroid/graphics/Point;ILandroid/graphics/RectF;ZZZLjava/util/List;Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;ZLandroid/view/MotionEvent;Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)V
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Point;",
            "I",
            "Landroid/graphics/RectF;",
            "ZZZ",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;",
            "Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;",
            "Z",
            "Landroid/view/MotionEvent;",
            "Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    move-object/from16 v10, p1

    move-object/from16 v13, p7

    move-object/from16 v9, p8

    const-string v1, "displaySize"

    invoke-static {v10, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "fromLeashRect"

    move-object/from16 v3, p3

    invoke-static {v3, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "taskList"

    invoke-static {v13, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "taskViewMoveListener"

    invoke-static {v9, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "leashSizeCalculator"

    move-object/from16 v12, p11

    invoke-static {v12, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz v1, :cond_0

    const-string v1, "overlayWindow already attached."

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v1, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->rootView:Landroid/widget/FrameLayout;

    if-nez v1, :cond_1

    const-string v1, "createAndAddGestureView, rootView is not initialized"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->addGestureTaskOverlay()V

    :cond_1
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "fromLeashRect is empty."

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    if-eqz p4, :cond_3

    invoke-interface/range {p7 .. p7}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;

    iget-object v2, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->context:Landroid/content/Context;

    invoke-direct {v1, v2, v9, v10}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;Landroid/graphics/Point;)V

    iput-object v1, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    goto :goto_0

    :cond_3
    new-instance v14, Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iget-object v2, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->context:Landroid/content/Context;

    iget-object v4, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->launchTaskHelper:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    iget-object v5, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-object v1, v14

    move-object/from16 v3, p3

    move/from16 v6, p2

    move/from16 v7, p5

    move/from16 v8, p4

    move-object/from16 v9, p8

    move-object/from16 v10, p1

    move/from16 v11, p9

    move-object/from16 v12, p11

    invoke-direct/range {v1 .. v12}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;-><init>(Landroid/content/Context;Landroid/graphics/RectF;Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;IZZLcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;Landroid/graphics/Point;ZLcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)V

    iput-object v14, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    invoke-interface {v14, v13}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->addViewList(Ljava/util/List;)V

    :goto_0
    iget-object v1, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createAndAddGestureView : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz v1, :cond_6

    iget-object v1, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->windowManager:Landroid/view/WindowManager;

    iget-object v2, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->rootView:Landroid/widget/FrameLayout;

    const/4 v3, 0x0

    const-string v4, "rootView"

    if-eqz v2, :cond_5

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static {p0, v6, v6, v5, v3}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->getOverlayWindowParams$default(Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;IIILjava/lang/Object;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->rootView:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_4

    iget-object v2, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    const-string v3, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_1

    :cond_4
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_5
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_6
    :goto_1
    iget-object v0, v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz v0, :cond_7

    move/from16 v1, p6

    move-object/from16 v2, p10

    invoke-interface {v0, v1, v2}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->requestAppearTaskList(ZLandroid/view/MotionEvent;)V

    :cond_7
    return-void
.end method

.method public final disappearTaskListWithAnimation()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->disappearTaskListWithAnimation()V

    :cond_0
    return-void
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getOverlayWindowParams(II)Landroid/view/WindowManager$LayoutParams;
    .locals 2

    new-instance p0, Landroid/view/WindowManager$LayoutParams;

    const/4 v0, -0x3

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, v0}, Landroid/view/WindowManager$LayoutParams;-><init>(III)V

    const/high16 v0, 0x20000

    invoke-virtual {p0, v0}, Landroid/view/WindowManager$LayoutParams;->semAddExtensionFlags(I)V

    const/high16 v0, 0x4000000

    invoke-virtual {p0, v0}, Landroid/view/WindowManager$LayoutParams;->semAddExtensionFlags(I)V

    const/16 v0, 0xa48

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v0, 0x108

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    const-string v0, "RecentsTransitionOverlay"

    invoke-virtual {p0, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->width:I

    iput p2, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 p1, 0x50

    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    invoke-virtual {p0, v1}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    const/4 p1, 0x3

    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTargetTaskRecyclerViewPosition()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->getTargetTaskRecyclerViewPosition()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isContentsAppeared()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->isTaskListAppeared()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isCreatedFromHome()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->isCreatedFromHome()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isCreatedGestureView()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final move(Landroid/view/MotionEvent;Landroid/graphics/Rect;Z)V
    .locals 1

    const-string v0, "motionEvent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "topDrawnRect"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2, p3}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->move(Landroid/view/MotionEvent;Landroid/graphics/Rect;Z)V

    :cond_0
    return-void
.end method

.method public final onStartQuickSwitchLaunchTask(FLandroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "motionEvent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->onStartQuickSwitchLaunchTask(FLandroid/view/MotionEvent;)V

    :cond_0
    return-void
.end method

.method public final onStartQuickSwitchWithThreeFinger(Z)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->onStartQuickSwitchWithThreeFinger(Z)V

    :cond_0
    return-void
.end method

.method public removeOverlayWindow()V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "removeGestureTaskListView : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->rootView:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const-string v0, "rootView is not initialized."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->clear()V

    :cond_0
    iput-object v1, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    return-void

    :cond_1
    iget-object v2, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->windowManager:Landroid/view/WindowManager;

    const-string v3, "rootView"

    if-eqz v0, :cond_4

    const/4 v4, 0x1

    invoke-virtual {p0, v4, v4}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->getOverlayWindowParams(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object v4

    invoke-interface {v2, v0, v4}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->clear()V

    iget-object v2, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->rootView:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_2

    check-cast v0, Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_0

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    :goto_0
    iput-object v1, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    return-void

    :cond_4
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final sendActionDownTouchEvent(Landroid/view/MotionEvent;)V
    .locals 2

    const-string v0, "motionEvent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendActionDownTouchEvent : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->gestureView:Lcom/honeyspace/gesture/presentation/GestureViewInterface;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->onActionDownEvent(Landroid/view/MotionEvent;)V

    :cond_0
    return-void
.end method

.method public updateOverlayWindow()V
    .locals 0

    return-void
.end method
