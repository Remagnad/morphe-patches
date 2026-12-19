.class public final Lcom/honeyspace/gesture/presentation/GestureTaskListView;
.super Lcom/honeyspace/gesture/presentation/TaskListContainer;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/presentation/GestureViewInterface;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/presentation/GestureTaskListView$Companion;
    }
.end annotation


# static fields
.field private static final APPEAR_TASK_LIST_ANIM_DURATION:J = 0x1f4L

.field private static final APPEAR_TASK_LIST_TIME_OUT_DURATION_MS:J = 0x1f4L

.field public static final Companion:Lcom/honeyspace/gesture/presentation/GestureTaskListView$Companion;

.field private static final DISAPPEAR_TASK_LIST_ANIM_DURATION:J = 0x12cL

.field private static final DUMMY_CHILD_COUNT:I = 0x2

.field private static final INVALID_PROGRESS:F


# instance fields
.field private final appLockRepository$delegate:Lmm/d;

.field private appearTaskListAnimator:Landroid/animation/AnimatorSet;

.field private centerMostIndex:I

.field private final centerRunningTask:Z

.field private final displaySize:Landroid/graphics/Point;

.field private final firstStartScrollX$delegate:Lmm/d;

.field private firstTaskIdSparseArray:Landroid/util/SparseIntArray;

.field private final isHomeQuickSwitch:Z

.field private isLaunchTaskRequested:Z

.field private final isToggle:Z

.field private isTouchMoving:Z

.field private lastScale:F

.field private final latestTopDrawnRect:Landroid/graphics/Rect;

.field private final launchTaskHelper:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

.field private leashRunningTaskView:Landroid/view/View;

.field private final leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

.field private loadIndexMarkArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private recentEnteringAnimationHelper:Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;

.field private requestThumbnailDataCount:I

.field private final runningTaskId:I

.field private runningTaskIndex:I

.field private final scrollChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final scrollInterpolator:Landroid/view/animation/Interpolator;

.field private final scrollScaleUpAnimationHelper:Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;

.field private final styler$delegate:Lmm/d;

.field private final tag:Ljava/lang/String;

.field private final taskChangerRepository$delegate:Lmm/d;

.field private taskList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;"
        }
    .end annotation
.end field

.field private final taskListAppear:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

.field private final thumbnailLoadCompleteCount:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

.field private final updateThumbnailData:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final windowBounds$delegate:Lmm/d;

.field private final windowContext$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->Companion:Lcom/honeyspace/gesture/presentation/GestureTaskListView$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/graphics/RectF;Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;IZZLcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;Landroid/graphics/Point;ZLcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)V
    .locals 12

    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p8

    move-object/from16 v5, p9

    move-object/from16 v6, p11

    const-string v7, "context"

    invoke-static {p1, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "fromLeashRect"

    move-object v8, p2

    invoke-static {p2, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "launchTaskHelper"

    invoke-static {p3, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "topTaskUseCase"

    invoke-static {v3, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "taskViewMoveListener"

    invoke-static {v4, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "displaySize"

    invoke-static {v5, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "leashSizeCalculator"

    invoke-static {v6, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/presentation/TaskListContainer;-><init>(Landroid/content/Context;)V

    .line 3
    iput-object v2, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->launchTaskHelper:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    .line 4
    iput-object v3, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move/from16 v2, p5

    .line 5
    iput v2, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->runningTaskId:I

    move/from16 v2, p6

    .line 6
    iput-boolean v2, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isToggle:Z

    move/from16 v2, p7

    .line 7
    iput-boolean v2, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isHomeQuickSwitch:Z

    .line 8
    iput-object v4, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    .line 9
    iput-object v5, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->displaySize:Landroid/graphics/Point;

    move/from16 v2, p10

    .line 10
    iput-boolean v2, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->centerRunningTask:Z

    .line 11
    iput-object v6, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    const-string v2, "GestureTaskListView"

    .line 12
    iput-object v2, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->tag:Ljava/lang/String;

    const/4 v2, -0x1

    .line 13
    iput v2, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->runningTaskIndex:I

    const/high16 v3, 0x3f800000    # 1.0f

    .line 14
    iput v3, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->lastScale:F

    .line 15
    new-instance v3, Landroid/util/SparseIntArray;

    invoke-direct {v3}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->firstTaskIdSparseArray:Landroid/util/SparseIntArray;

    .line 16
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->loadIndexMarkArray:Ljava/util/ArrayList;

    .line 17
    iput v2, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->centerMostIndex:I

    .line 18
    new-instance v2, Lcom/honeyspace/gesture/presentation/GestureTaskListView$firstStartScrollX$2;

    invoke-direct {v2, p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$firstStartScrollX$2;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->firstStartScrollX$delegate:Lmm/d;

    const/4 v2, 0x0

    .line 19
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->thumbnailLoadCompleteCount:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 20
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskList:Ljava/util/List;

    .line 21
    new-instance v3, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;

    new-instance v4, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollScaleUpAnimationHelper$1;

    invoke-direct {v4, p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollScaleUpAnimationHelper$1;-><init>(Ljava/lang/Object;)V

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;-><init>(Landroid/view/ViewGroup;Lum/f;)V

    iput-object v3, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->scrollScaleUpAnimationHelper:Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;

    const/4 v3, 0x0

    const/4 v4, 0x7

    .line 22
    invoke-static {v2, v2, v3, v4, v3}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v5

    iput-object v5, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->scrollChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 23
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v5}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    iput-object v5, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskListAppear:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 24
    invoke-static {p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRect(Landroid/graphics/RectF;)Landroid/graphics/Rect;

    move-result-object v5

    iput-object v5, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->latestTopDrawnRect:Landroid/graphics/Rect;

    .line 25
    new-instance v5, Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowContext$2;

    invoke-direct {v5, p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowContext$2;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    invoke-static {v5}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v5

    iput-object v5, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->windowContext$delegate:Lmm/d;

    .line 26
    new-instance v5, Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowBounds$2;

    invoke-direct {v5, p1, p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowBounds$2;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    invoke-static {v5}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v5

    iput-object v5, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->windowBounds$delegate:Lmm/d;

    .line 27
    new-instance v5, Lcom/honeyspace/gesture/presentation/GestureTaskListView$appLockRepository$2;

    invoke-direct {v5, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$appLockRepository$2;-><init>(Landroid/content/Context;)V

    invoke-static {v5}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v5

    iput-object v5, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->appLockRepository$delegate:Lmm/d;

    .line 28
    new-instance v5, Lcom/honeyspace/gesture/presentation/GestureTaskListView$styler$2;

    invoke-direct {v5, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$styler$2;-><init>(Landroid/content/Context;)V

    invoke-static {v5}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v5

    iput-object v5, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->styler$delegate:Lmm/d;

    .line 29
    new-instance v5, Lcom/honeyspace/gesture/presentation/GestureTaskListView$taskChangerRepository$2;

    invoke-direct {v5, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$taskChangerRepository$2;-><init>(Landroid/content/Context;)V

    invoke-static {v5}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v5

    iput-object v5, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskChangerRepository$delegate:Lmm/d;

    .line 30
    invoke-static {v2, v2, v3, v4, v3}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    iput-object v4, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->updateThumbnailData:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 31
    new-instance v4, Lr8/a;

    const/4 v5, 0x3

    invoke-direct {v4, v5}, Lr8/a;-><init>(I)V

    iput-object v4, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->scrollInterpolator:Landroid/view/animation/Interpolator;

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f070ae3

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->setPageSpacing(I)V

    .line 33
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 34
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    const/4 v1, 0x0

    .line 35
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 36
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;

    invoke-direct {v5, p0, v3}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x3

    const/4 v11, 0x0

    move-object p1, v1

    move-object p2, v8

    move-object p3, v9

    move-object/from16 p4, v5

    move/from16 p5, v10

    move-object/from16 p6, v11

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 37
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v5, Lcom/honeyspace/gesture/presentation/GestureTaskListView$2;

    invoke-direct {v5, p0, v3}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$2;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lkotlin/coroutines/Continuation;)V

    move-object p1, v1

    move-object/from16 p4, v5

    move/from16 p5, v6

    move-object/from16 p6, v7

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 38
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v5, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3;

    invoke-direct {v5, p0, v3}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    move-object p0, v1

    move-object p1, v2

    move-object p2, v4

    move-object p3, v5

    move/from16 p4, v0

    move-object/from16 p5, v3

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/graphics/RectF;Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;IZZLcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;Landroid/graphics/Point;ZLcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;ILkotlin/jvm/internal/f;)V
    .locals 13

    move/from16 v0, p12

    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move v11, v0

    goto :goto_0

    :cond_0
    move/from16 v11, p10

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v12, p11

    .line 1
    invoke-direct/range {v1 .. v12}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;-><init>(Landroid/content/Context;Landroid/graphics/RectF;Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;IZZLcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;Landroid/graphics/Point;ZLcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)V

    return-void
.end method

.method public static final synthetic access$collectTaskSceneData(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->collectTaskSceneData(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$createWindowContext(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Landroid/content/Context;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->createWindowContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$endCallbackAnimateToRecent(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->endCallbackAnimateToRecent()V

    return-void
.end method

.method public static final synthetic access$getRecentEnteringAnimationHelper$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->recentEnteringAnimationHelper:Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;

    return-object p0
.end method

.method public static final synthetic access$getRequestThumbnailDataCount$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->requestThumbnailDataCount:I

    return p0
.end method

.method public static final synthetic access$getRunningTaskIndex$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->runningTaskIndex:I

    return p0
.end method

.method public static final synthetic access$getScaleRatio(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/view/View;)F
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getScaleRatio(Landroid/view/View;)F

    move-result p0

    return p0
.end method

.method public static final synthetic access$getScrollChanged$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->scrollChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public static final synthetic access$getScrollScaleUpAnimationHelper$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->scrollScaleUpAnimationHelper:Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;

    return-object p0
.end method

.method public static final synthetic access$getStyler(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getTaskListAppear$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskListAppear:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$getTaskViewMoveListener$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    return-object p0
.end method

.method public static final synthetic access$getThumbnailLoadCompleteCount$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->thumbnailLoadCompleteCount:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$getTopTaskUseCase$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    return-object p0
.end method

.method public static final synthetic access$getUpdateThumbnailData$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->updateThumbnailData:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public static final synthetic access$getWindowBounds(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getWindowContext(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Landroid/content/Context;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getWindowContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getWindowSize(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Landroid/graphics/Point;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getWindowSize()Landroid/graphics/Point;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$isHomeQuickSwitch$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isHomeQuickSwitch:Z

    return p0
.end method

.method public static final synthetic access$isTouchMoving$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isTouchMoving:Z

    return p0
.end method

.method public static final synthetic access$moveTaskToTopDrawnPosition(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->moveTaskToTopDrawnPosition()V

    return-void
.end method

.method public static final synthetic access$onScrollEnd(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->onScrollEnd()V

    return-void
.end method

.method public static final synthetic access$setRecentEnteringAnimationHelper$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->recentEnteringAnimationHelper:Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;

    return-void
.end method

.method public static final synthetic access$startScrollToDestination(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->startScrollToDestination(FLandroid/view/MotionEvent;Z)V

    return-void
.end method

.method public static final synthetic access$updateLeashWithRunningTaskView(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FFFZ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->updateLeashWithRunningTaskView(FFFZ)V

    return-void
.end method

.method public static final synthetic access$updateRunningTaskIndex(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->updateRunningTaskIndex()V

    return-void
.end method

.method private final addDummyChildViews(Landroid/widget/FrameLayout$LayoutParams;)V
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isToggle:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-ge v0, v1, :cond_1

    new-instance v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private final backToHomeScreenIfNeeded()V
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isHomeQuickSwitch:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getNextPage()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRunningFreeForm()Z

    move-result v2

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_1
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getTasks()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_3

    move v1, v3

    :cond_3
    if-nez v1, :cond_4

    if-eqz v2, :cond_5

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->gotoHome()V

    :cond_5
    return-void
.end method

.method private final canMove(Landroid/graphics/Rect;)Z
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-eqz v0, :cond_1

    const-string p1, "Not visible. block to move"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v3

    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can\'t move rect. topDrawnRect : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v3

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpg-float v0, v0, v1

    if-nez v0, :cond_3

    move v0, v2

    goto :goto_1

    :cond_3
    move v0, v3

    :goto_1
    if-eqz v0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can\'t move rect. Not measured : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v3

    :cond_4
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-le v0, v1, :cond_5

    move v0, v2

    goto :goto_2

    :cond_5
    move v0, v3

    :goto_2
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v4

    if-le v1, v4, :cond_6

    move v1, v2

    goto :goto_3

    :cond_6
    move v1, v3

    :goto_3
    if-eq v0, v1, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Not matched orientation with DrawnRect "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", ("

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v3

    :cond_7
    iget-boolean p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isLaunchTaskRequested:Z

    if-eqz p1, :cond_8

    const-string p1, "Can\'t move rect. LaunchTask has Requested"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v3

    :cond_8
    return v2
.end method

.method private final collectTaskSceneData(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/android/systemui/shared/recents/model/Task;",
            ">;",
            "Ljava/util/List<",
            "Lcom/android/systemui/shared/recents/model/ThumbnailData;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneData;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_APP_LOCK()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getAppLockRepository()Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;->getAppLockEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {p1, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/shared/recents/model/Task;

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v5

    iget-object v6, v4, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v6, v6, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual {v5, v6, v2}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getTaskThumbnail(IZ)Lcom/android/systemui/shared/recents/model/ThumbnailData;

    move-result-object v5

    const-string v6, "thumbnailData"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getAppLockRepository()Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;

    move-result-object v6

    invoke-interface {v6, v4}, Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;->isAppLocked(Lcom/android/systemui/shared/recents/model/Task;)Z

    move-result v4

    if-eqz v4, :cond_1

    move v4, v2

    goto :goto_2

    :cond_1
    move v4, v1

    :goto_2
    if-eqz v4, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getAppLockRepository()Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;->getAppLockBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    goto :goto_3

    :cond_2
    iget-object v6, v5, Lcom/android/systemui/shared/recents/model/ThumbnailData;->thumbnail:Landroid/graphics/Bitmap;

    :goto_3
    invoke-static {v5, v6, v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getTaskSceneData(Lcom/android/systemui/shared/recents/model/ThumbnailData;Landroid/graphics/Bitmap;Z)Lcom/honeyspace/ui/common/taskScene/TaskSceneData;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    return-object v3
.end method

.method private final createWindowContext()Landroid/content/Context;
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "context.createWindowCont\u2026           null\n        )"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static synthetic e(Lcom/honeyspace/gesture/presentation/GestureTaskListView;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->onStartQuickSwitchWithThreeFinger$lambda$25$lambda$24(Lcom/honeyspace/gesture/presentation/GestureTaskListView;I)V

    return-void
.end method

.method private final endCallbackAnimateToRecent()V
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isHomeQuickSwitch:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->removeOverlayWindow()V

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->requestFinishRecentsAnimation()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashRunningTaskView:Landroid/view/View;

    instance-of v0, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->hideLeashOverlayTarget()V

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashRunningTaskView:Landroid/view/View;

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.taskScene.TaskSceneView"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getTasks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->screenshotTaskToRecents(Ljava/util/List;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->requestFinishRecentsAnimation()V

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->onFinishAnimatingToRecents()V

    return-void
.end method

.method public static synthetic f(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->onStartQuickSwitchLaunchTask$lambda$12$lambda$11(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;)V

    return-void
.end method

.method private final findAnimateTargetViews(Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->firstTaskIdSparseArray:Landroid/util/SparseIntArray;

    const/4 v3, -0x1

    invoke-virtual {v2, v1, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private final findRunningTaskIndex()I
    .locals 5

    iget v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->runningTaskId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isHomeQuickSwitch:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    add-int/lit8 p0, p0, -0x2

    if-ge p0, v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, p0

    :cond_1
    :goto_0
    return v1

    :cond_2
    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    invoke-virtual {v0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.common.taskScene.TaskSceneView"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    iget v4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->runningTaskId:I

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->hasTaskId(I)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p0

    return p0

    :cond_4
    return v1
.end method

.method private final finishWithFadeInHomeAnimation()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/honeyspace/gesture/presentation/c;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/honeyspace/gesture/presentation/c;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v1, Lcom/honeyspace/gesture/presentation/GestureTaskListView$finishWithFadeInHomeAnimation$lambda$15$$inlined$doOnEnd$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$finishWithFadeInHomeAnimation$lambda$15$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private static final finishWithFadeInHomeAnimation$lambda$15$lambda$13(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/animation/ValueAnimator;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {p0, p1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->homeFadeOutProgress(F)V

    return-void
.end method

.method public static synthetic g(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/view/MotionEvent;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->requestAppearTaskList$lambda$17(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/view/MotionEvent;)V

    return-void
.end method

.method private final getAppLockRepository()Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->appLockRepository$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;

    return-object p0
.end method

.method private final getAvailableWindowScale()Landroid/graphics/PointF;
    .locals 4

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/Insets;)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v2, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->divide(FIF)F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p0

    invoke-static {v0, p0, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->divide(FIF)F

    move-result p0

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v1, p0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method private final getCurrentHomeFadeOutProgress()F
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/TaskListContainer;->mIsRtl:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getFirstStartScrollX()I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getFirstStartScrollX()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v1

    :goto_0
    sub-int/2addr v0, v1

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->displaySize:Landroid/graphics/Point;

    iget p0, p0, Landroid/graphics/Point;->x:I

    int-to-float p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p0, v1

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Lk9/c;->n(FFF)F

    move-result v0

    div-float/2addr v0, p0

    return v0
.end method

.method private final getFadeInHomeValueAnimator()Landroid/animation/ValueAnimator;
    .locals 4

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getCurrentHomeFadeOutProgress()F

    move-result v0

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    const/4 v3, 0x0

    aput v3, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->scrollInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v1, Lcom/honeyspace/gesture/presentation/c;

    invoke-direct {v1, p0, v2}, Lcom/honeyspace/gesture/presentation/c;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-object v0
.end method

.method private static final getFadeInHomeValueAnimator$lambda$22$lambda$21(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/animation/ValueAnimator;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {p0, p1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->homeFadeOutProgress(F)V

    return-void
.end method

.method private final getFirstStartScrollX()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->firstStartScrollX$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final getLeashViewRect(Landroid/view/View;FF)Lmm/f;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "FF)",
            "Lmm/f;"
        }
    .end annotation

    const/4 p0, 0x2

    new-array p0, p0, [I

    invoke-virtual {p1, p0}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p2

    float-to-int p2, v0

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p3

    float-to-int p3, v0

    int-to-float v0, p2

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result v1

    mul-float/2addr v1, v0

    float-to-int v0, v1

    int-to-float v1, p3

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p1

    mul-float/2addr p1, v1

    float-to-int p1, p1

    new-instance v1, Landroid/graphics/Rect;

    const/4 v2, 0x0

    aget v3, p0, v2

    const/4 v4, 0x1

    aget v5, p0, v4

    add-int/2addr p2, v3

    add-int/2addr p3, v5

    invoke-direct {v1, v3, v5, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance p2, Landroid/graphics/Rect;

    aget p3, p0, v2

    aget p0, p0, v4

    add-int/2addr v0, p3

    add-int/2addr p1, p0

    invoke-direct {p2, p3, p0, v0, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance p0, Lmm/f;

    invoke-direct {p0, v1, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method private final getScaleRatio(Landroid/view/View;)F
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p0

    const/4 v0, 0x0

    cmpg-float p0, p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result p0

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p1

    div-float/2addr p0, p1

    return p0
.end method

.method private final getScrollDelta(Landroid/view/MotionEvent;)F
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/TaskListContainer;->mOrientationHandler:Lcom/honeyspace/gesture/presentation/PagedOrientationHandler;

    invoke-interface {v0, p0}, Lcom/honeyspace/gesture/presentation/PagedOrientationHandler;->getPrimaryScale(Landroid/view/View;)F

    move-result v0

    iget v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->lastScale:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    const/4 v3, 0x0

    if-lez v1, :cond_0

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getPivotX()F

    move-result v1

    sub-float/2addr p1, v1

    mul-float v1, p1, v0

    iget v4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->lastScale:F

    div-float/2addr v1, v4

    sub-float/2addr v1, p1

    add-float/2addr v1, v2

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iput v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->lastScale:F

    cmpg-float p0, v0, v2

    if-nez p0, :cond_1

    const/4 v3, 0x1

    :cond_1
    if-nez v3, :cond_2

    div-float/2addr v1, v0

    :cond_2
    return v1
.end method

.method private final getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->styler$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    return-object p0
.end method

.method private final getTaskChangerRepository()Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskChangerRepository$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    return-object p0
.end method

.method private final getValidSnapToPageIndex(I)I
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isHomeQuickSwitch:Z

    if-eqz v0, :cond_0

    return p1

    :cond_0
    const-string v0, "whichPage : "

    const/4 v1, 0x2

    if-ge p1, v1, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " go to 2"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    sub-int/2addr v2, v1

    if-lt p1, v2, :cond_2

    add-int/lit8 v2, p1, -0x2

    add-int/lit8 v2, v2, -0x1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " go to "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    sub-int/2addr p0, v1

    add-int/lit8 p0, p0, -0x1

    return p0

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return p1
.end method

.method private final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->windowBounds$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method private final getWindowContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->windowContext$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    return-object p0
.end method

.method private final getWindowSize()Landroid/graphics/Point;
    .locals 2

    new-instance v0, Landroid/graphics/Point;

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->displaySize:Landroid/graphics/Point;

    iget v1, p0, Landroid/graphics/Point;->x:I

    iget p0, p0, Landroid/graphics/Point;->y:I

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public static synthetic h(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->onStartQuickSwitchLaunchTask$lambda$12(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;)V

    return-void
.end method

.method public static synthetic i(Lcom/honeyspace/gesture/presentation/GestureTaskListView;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->onStartQuickSwitchWithThreeFinger$lambda$25(Lcom/honeyspace/gesture/presentation/GestureTaskListView;I)V

    return-void
.end method

.method private final isLeashRunningTaskHidden()Z
    .locals 5

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getTaskChangerRepository()Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getTaskChangerLayout()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    iget v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->runningTaskIndex:I

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    sub-int/2addr v3, v1

    iget-boolean p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isToggle:Z

    const/4 v4, 0x0

    if-eqz p0, :cond_0

    move v2, v4

    :cond_0
    sub-int/2addr v3, v2

    if-ne v0, v3, :cond_1

    goto :goto_0

    :cond_1
    move v1, v4

    :cond_2
    :goto_0
    return v1
.end method

.method private final isPopupWindowTaskVisible(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)Z
    .locals 2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRunningFreeForm()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-static {}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getVisibleTasks()Ljava/util/List;

    move-result-object p0

    const-string v1, "getInstance().visibleTasks"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningTaskInfo;

    iget v1, v1, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    invoke-virtual {p1, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->hasTaskId(I)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method public static synthetic j(F)F
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->scrollInterpolator$lambda$0(F)F

    move-result p0

    return p0
.end method

.method public static synthetic k(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getFadeInHomeValueAnimator$lambda$22$lambda$21(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static synthetic l(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->finishWithFadeInHomeAnimation$lambda$15$lambda$13(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method private final loadThumbnailDataIfNeeded()V
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getVisibleChildrenRange()[I

    move-result-object v0

    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    const/4 v3, 0x1

    aget v0, v0, v3

    if-ne v0, v2, :cond_0

    goto :goto_1

    :cond_0
    if-gt v1, v0, :cond_1

    :goto_0
    invoke-direct {p0, v1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->requestThumbnailData(I)V

    if-eq v1, v0, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private final moveTaskToTopDrawnPosition()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashRunningTaskView:Landroid/view/View;

    if-nez v0, :cond_0

    const-string v0, "Can\'t move TaskList, LeashRunningTaskView is null."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->latestTopDrawnRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->setTaskListScale(F)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v0

    iput v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->lastScale:F

    const/4 v0, 0x2

    new-array v0, v0, [I

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashRunningTaskView:Landroid/view/View;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->latestTopDrawnRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v2

    div-float/2addr v0, v2

    float-to-int v0, v0

    if-eqz v0, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "move by Leash: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->scrollBy(II)V

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->latestTopDrawnRect:Landroid/graphics/Rect;

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->translateVerticalIfNeeded(Landroid/graphics/Rect;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->updateTaskSceneScale()V

    return-void
.end method

.method private final onScrollEnd()V
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isLaunchTaskRequested:Z

    if-eqz v0, :cond_0

    const-string v0, "onScrollEnd return already launch task"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getNextPage()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    check-cast v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getTasks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->homeFadeOutProgress(F)V

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->requestFinishRecentsAnimation()V

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->removeOverlayWindow()V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getNextPage()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "groupTask is empty. Can\'t launch task. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_2
    iget v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->runningTaskId:I

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->hasTaskId(I)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v0, "onPageEndTransition Last task. Finish"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->requestFinishRecentsAnimation()V

    return-void

    :cond_3
    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isPopupWindowTaskVisible(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v0, "requestFinishRecentsAnimation. Because Popup task is visible."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isHomeQuickSwitch:Z

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->finishWithFadeInHomeAnimation()V

    goto :goto_0

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->requestFinishRecentsAnimation()V

    :goto_0
    return-void

    :cond_5
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getTasks()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v1, v1, Lcom/android/systemui/shared/recents/model/Task;->topActivity:Landroid/content/ComponentName;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onPageEndTransition will Launch Task :   "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isLaunchTaskRequested:Z

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->launchTaskHelper:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    new-instance v2, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onScrollEnd$1;

    invoke-direct {v2, v0, p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onScrollEnd$1;-><init>(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    invoke-virtual {v1, v0, v2}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->launchTask(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;Lum/a;)V

    return-void
.end method

.method private static final onStartQuickSwitchLaunchTask$lambda$12(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$motionEvent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/gesture/presentation/d;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/honeyspace/gesture/presentation/d;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final onStartQuickSwitchLaunchTask$lambda$12$lambda$11(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$motionEvent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onStartQuickSwitchLaunchTask, Run after onLayout, childCount: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->setIsBeingDragged(Z)V

    iput-boolean v0, p0, Lcom/honeyspace/gesture/presentation/TaskListContainer;->mIsPageInTransition:Z

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->startQuickSwitchLaunchTask(FLandroid/view/MotionEvent;)V

    return-void
.end method

.method private static final onStartQuickSwitchWithThreeFinger$lambda$25(Lcom/honeyspace/gesture/presentation/GestureTaskListView;I)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/gesture/presentation/b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/honeyspace/gesture/presentation/b;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;II)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final onStartQuickSwitchWithThreeFinger$lambda$25$lambda$24(Lcom/honeyspace/gesture/presentation/GestureTaskListView;I)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getValidSnapToPageIndex(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->snapToPage(I)Z

    return-void
.end method

.method private final progress(Lmm/f;F)F
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmm/f;",
            "F)F"
        }
    .end annotation

    iget-object p0, p1, Lmm/f;->e:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    iget-object v0, p1, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object p1, p1, Lmm/f;->e:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    sub-float/2addr v0, p1

    mul-float/2addr v0, p2

    add-float/2addr v0, p0

    return v0
.end method

.method private final refresh()V
    .locals 6

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/presentation/GestureTaskListView$refresh$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$refresh$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private static final requestAppearTaskList$lambda$17(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->requestTaskListAppearAnimation(Landroid/view/MotionEvent;)V

    return-void
.end method

.method private final requestTaskListAppearAnimation(Landroid/view/MotionEvent;)V
    .locals 6

    const-string v0, "requestTaskListAppearAnimation"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->setLastMotion(F)V

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->loadThumbnailDataIfNeeded()V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final requestThumbnailData(I)V
    .locals 11

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->loadIndexMarkArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "loadIndexMarkArray[childIndex]"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->loadIndexMarkArray:Ljava/util/ArrayList;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p1, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->requestThumbnailDataCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->requestThumbnailDataCount:I

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    invoke-static {v0, p1}, Lcn/m;->y0(Lcn/j;I)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    move-object v3, v0

    if-eqz v3, :cond_2

    invoke-static {v3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-static {v3}, Lcom/honeyspace/common/di/ViewDispatcherProviderKt;->getDefaultDispatcher(Landroid/view/View;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v7

    const/4 v8, 0x0

    new-instance v9, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;

    const/4 v6, 0x0

    move-object v1, v9

    move-object v2, p0

    move v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lcom/honeyspace/ui/common/taskScene/TaskSceneView;Ljava/util/List;ILkotlin/coroutines/Continuation;)V

    const/4 p0, 0x2

    const/4 v10, 0x0

    move-object v5, v0

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move v9, p0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2
    return-void
.end method

.method private static final scrollInterpolator$lambda$0(F)F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p0, v0

    mul-float v0, p0, p0

    mul-float/2addr v0, p0

    const/4 p0, 0x1

    int-to-float p0, p0

    add-float/2addr v0, p0

    return v0
.end method

.method private final scrollToDestinationAfterTaskAppeared(FLandroid/view/MotionEvent;Z)V
    .locals 10

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskListAppear:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "scrollToDestination, TaskList already appeared."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->startScrollToDestination(FLandroid/view/MotionEvent;Z)V

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;

    const/4 v9, 0x0

    move-object v4, v0

    move-object v5, p0

    move v6, p1

    move-object v7, p2

    move v8, p3

    invoke-direct/range {v4 .. v9}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;ZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_0
    return-void
.end method

.method private final sendLeashTaskPosition(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;FZ)V
    .locals 8

    const/4 v0, 0x0

    cmpg-float v0, p4, v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {v0, p3}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->setFullscreenProgress(Landroid/graphics/Rect;)V

    :cond_1
    iget-object p3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {p3}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getFullScreenProgress()F

    move-result v5

    iget-object p3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    new-instance v7, Lcom/honeyspace/sdk/source/entity/LeashTask;

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {p0, v5, p4}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getCurrentCornerRadius(FF)F

    move-result v2

    move-object v0, v7

    move-object v1, p1

    move-object v3, p2

    move v4, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/sdk/source/entity/LeashTask;-><init>(Landroid/view/View;FLandroid/graphics/Rect;FFZ)V

    invoke-interface {p3, v7}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->onLeashTaskMove(Lcom/honeyspace/sdk/source/entity/LeashTask;)V

    return-void
.end method

.method private final setTaskListScale(F)V
    .locals 3

    invoke-static {p1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_2

    cmpl-float v0, p1, v1

    if-lez v0, :cond_1

    move p1, v1

    :cond_1
    move v1, p1

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "scale value is wrong. "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    invoke-static {p0, v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->setScale(Landroid/view/View;F)V

    return-void
.end method

.method private final startQuickSwitchLaunchTask(FLandroid/view/MotionEvent;)V
    .locals 6

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "Child count is 0. Need to check condition."

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/TaskListContainer;->mIsPageInTransition:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->isHandlingTouch()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iget-boolean v2, p0, Lcom/honeyspace/gesture/presentation/TaskListContainer;->mIsPageInTransition:Z

    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->isHandlingTouch()Z

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "startQuickSwitchLaunchTask, Request Scroll(SnapToPage) and LaunchTask., mIsPageInTransition :"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isHandlingTouch "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isTouchMoving:Z

    invoke-direct {p0, p1, p2, v0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->scrollToDestinationAfterTaskAppeared(FLandroid/view/MotionEvent;Z)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->backToHomeScreenIfNeeded()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "context"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "Next previous app by gesture swipe"

    new-instance p2, Ltf/d;

    invoke-direct {p2, p0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p0, Ltf/a;

    invoke-direct {p0}, Ltf/a;-><init>()V

    iput-object p1, p0, Ltf/a;->a:Ljava/lang/String;

    invoke-static {p2, p0}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    return-void
.end method

.method private final startScrollToDestination(FLandroid/view/MotionEvent;Z)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->scrollScaleUpAnimationHelper:Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->startTaskListScaleUpAnimation()V

    if-eqz p3, :cond_0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->onActionUpTouchEventWhenScrollWasSkip(Ljava/lang/Float;Landroid/view/MotionEvent;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->onActionUpTouchEvent(FLandroid/view/MotionEvent;)V

    :goto_0
    return-void
.end method

.method private final translateVerticalIfNeeded(Landroid/graphics/Rect;)V
    .locals 4

    iget p1, p1, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->displaySize:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    int-to-float v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result v3

    mul-float/2addr v3, v0

    div-float/2addr v3, v2

    sub-float/2addr v1, v3

    sub-float/2addr p1, v1

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    move p1, v0

    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method private final updateLeashWithRunningTaskView(FFFZ)V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashRunningTaskView:Landroid/view/View;

    if-nez v0, :cond_0

    const-string p1, "RunningTaskView is not exist. Can\'t move leash"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-direct {p0, v0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getLeashViewRect(Landroid/view/View;FF)Lmm/f;

    move-result-object p1

    iget-object p2, p1, Lmm/f;->e:Ljava/lang/Object;

    move-object v3, p2

    check-cast v3, Landroid/graphics/Rect;

    iget-object p1, p1, Lmm/f;->h:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashRunningTaskView:Landroid/view/View;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    move-object v0, p0

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->sendLeashTaskPosition(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;FZ)V

    return-void
.end method

.method public static synthetic updateLeashWithRunningTaskView$default(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FFFZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->updateLeashWithRunningTaskView(FFFZ)V

    return-void
.end method

.method private final updateRunningTaskIndex()V
    .locals 5

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->findRunningTaskIndex()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->runningTaskIndex:I

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->setCurrentPage(I)V

    iget v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->runningTaskIndex:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashRunningTaskView:Landroid/view/View;

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isLeashRunningTaskHidden()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashRunningTaskView:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    :goto_0
    iget v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->runningTaskIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->loadIndexMarkArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isLeashRunningTaskHidden()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->loadIndexMarkArray:Ljava/util/ArrayList;

    iget p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->runningTaskIndex:I

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-void

    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashRunningTaskView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->loadIndexMarkArray:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "runningTaskIndex is Invalid page. "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", childCount = "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", MarkArray length = "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final updateTaskSceneScale()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getFullScreenProgress()F

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getAvailableWindowScale()Landroid/graphics/PointF;

    move-result-object v1

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    sget-object v3, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    iget v4, v1, Landroid/graphics/PointF;->x:F

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v3, v0, v5, v4}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setScaleX(F)V

    iget v4, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v3, v0, v5, v4}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {v2}, Landroid/view/View;->invalidate()V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public addViewList(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;)V"
        }
    .end annotation

    const-string v0, "taskList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addViewList "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskList:Ljava/util/List;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->addDummyChildViews(Landroid/widget/FrameLayout$LayoutParams;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getWindowContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->setRecentStyleData(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V

    invoke-static {p1}, Lnm/m;->Q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getTaskChangerRepository()Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getTaskChangerLayout()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    const/4 v5, 0x4

    const/4 v6, 0x1

    if-ne v4, v5, :cond_0

    move v3, v6

    :cond_0
    new-instance v4, Lcom/honeyspace/gesture/presentation/GestureTaskListView$addViewList$2$1;

    invoke-direct {v4, p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$addViewList$2$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    new-instance v5, Lcom/honeyspace/gesture/presentation/GestureTaskListView$addViewList$2$2;

    invoke-direct {v5, p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$addViewList$2$2;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    invoke-static {v3, v4, v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->ifElse(ZLum/a;Lum/a;)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;

    invoke-virtual {v4, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/GroupTask;->getTasks()Ljava/util/List;

    move-result-object v5

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v7

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/GroupTask;->isRunning()Z

    move-result v8

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/GroupTask;->isCoverLauncherTask()Ljava/util/List;

    move-result-object v9

    invoke-virtual {v4, v5, v7, v8, v9}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->bind(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;ZLjava/util/List;)V

    check-cast v3, Landroid/view/View;

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->firstTaskIdSparseArray:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v2

    iget-object v2, v2, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v2, v2, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual {v3, v2, v1}, Landroid/util/SparseIntArray;->append(II)V

    add-int/2addr v1, v6

    goto :goto_0

    :cond_1
    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->addDummyChildViews(Landroid/widget/FrameLayout$LayoutParams;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    :goto_1
    if-ge v3, p1, :cond_2

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->loadIndexMarkArray:Ljava/util/ArrayList;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public animateToRecentViewPositions(Lcom/honeyspace/sdk/source/entity/TaskViewInfo;)V
    .locals 14

    const-string v0, "taskViewInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getTaskIdList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    iget-object v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->firstTaskIdSparseArray:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getTaskIdList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    iget-object v3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->loadIndexMarkArray:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Lnm/m;->J0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    if-nez v3, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getRecentEnterAnimation()Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->getRecentEnterAnimator()Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->loadIndexMarkArray:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "finish to animate: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", Size of taskList "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-direct {p0, v2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->requestThumbnailData(I)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getTaskIdList()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "animateToRecentViewPosition : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->appearTaskListAnimator:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->pause()V

    :cond_3
    new-instance v0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;

    iget-object v4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->displaySize:Landroid/graphics/Point;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getTaskIdList()Ljava/util/List;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->findAnimateTargetViews(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isLeashRunningTaskHidden()Z

    move-result v1

    xor-int/lit8 v6, v1, 0x1

    new-instance v7, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$1;

    invoke-direct {v7, p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$1;-><init>(Ljava/lang/Object;)V

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;-><init>(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/source/entity/TaskViewInfo;Landroid/graphics/Point;Ljava/util/List;ZLum/g;)V

    iput-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->recentEnteringAnimationHelper:Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    new-instance v11, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2;

    const/4 v0, 0x0

    invoke-direct {v11, p0, p0, p1, v0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lcom/honeyspace/sdk/source/entity/TaskViewInfo;Lkotlin/coroutines/Continuation;)V

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public clear()V
    .locals 1

    const-string v0, "clear"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->loadIndexMarkArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->firstTaskIdSparseArray:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->recentEnteringAnimationHelper:Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->finishEnteringRecentsImmediate()V

    :cond_0
    return-void
.end method

.method public computeMaxScroll()I
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isHomeQuickSwitch:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/TaskListContainer;->mIsRtl:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getScrollForPage(I)I

    move-result p0

    return p0

    :cond_0
    invoke-super {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->computeMaxScroll()I

    move-result p0

    return p0
.end method

.method public computeMinScroll()I
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isHomeQuickSwitch:Z

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/honeyspace/gesture/presentation/TaskListContainer;->mIsRtl:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getScrollForPage(I)I

    move-result p0

    return p0

    :cond_0
    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isTouchMoving:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x3

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getScrollForPage(I)I

    move-result p0

    return p0

    :cond_1
    invoke-super {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->computeMinScroll()I

    move-result p0

    return p0
.end method

.method public disappearTaskListWithAnimation()V
    .locals 10

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    const-string v0, "taskListView is not visible So, Disappear animation is not needed"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-interface {p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->removeOverlayWindow()V

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getVisibleChildrenRange()[I

    move-result-object v0

    iget-boolean v4, p0, Lcom/honeyspace/gesture/presentation/TaskListContainer;->mIsRtl:Z

    if-eqz v4, :cond_2

    const/4 v4, -0x1

    goto :goto_1

    :cond_2
    move v4, v3

    :goto_1
    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getWindowSize()Landroid/graphics/Point;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Point;->x:I

    int-to-float v5, v5

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v6

    div-float/2addr v5, v6

    int-to-float v4, v4

    mul-float/2addr v5, v4

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    aget v6, v0, v2

    aget v0, v0, v3

    if-gt v6, v0, :cond_6

    :goto_2
    iget v7, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->runningTaskIndex:I

    if-eq v6, v7, :cond_5

    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    if-nez v7, :cond_3

    goto :goto_4

    :cond_3
    iget v8, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->runningTaskIndex:I

    if-ge v6, v8, :cond_4

    neg-float v8, v5

    goto :goto_3

    :cond_4
    move v8, v5

    :goto_3
    new-instance v9, Lmm/f;

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-direct {v9, v7, v8}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_4
    if-eq v6, v0, :cond_6

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_6
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskListAppear:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    const-wide/16 v5, 0x12c

    invoke-virtual {v0, v5, v6}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmm/f;

    iget-object v6, v5, Lmm/f;->e:Ljava/lang/Object;

    sget-object v7, Landroid/view/ViewGroup;->TRANSLATION_X:Landroid/util/Property;

    new-array v8, v3, [F

    iget-object v9, v5, Lmm/f;->h:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->floatValue()F

    move-result v9

    aput v9, v8, v2

    invoke-static {v6, v7, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    sget-object v6, Landroid/view/ViewGroup;->ALPHA:Landroid/util/Property;

    new-array v7, v3, [F

    aput v1, v7, v2

    iget-object v5, v5, Lmm/f;->e:Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_5

    :cond_7
    iget-boolean v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isHomeQuickSwitch:Z

    if-eqz v1, :cond_8

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getFadeInHomeValueAnimator()Landroid/animation/ValueAnimator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :cond_8
    new-instance v1, Lcom/honeyspace/gesture/presentation/GestureTaskListView$disappearTaskListWithAnimation$lambda$20$$inlined$doOnEnd$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$disappearTaskListWithAnimation$lambda$20$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance p0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, p0}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getTargetTaskRecyclerViewPosition()I
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->firstTaskIdSparseArray:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    return v1

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isToggle:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    :goto_0
    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->centerRunningTask:Z

    xor-int/2addr v0, v2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    sub-int/2addr v3, v2

    sub-int/2addr v3, v1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getNextPage()I

    move-result p0

    sub-int/2addr v3, p0

    if-ge v3, v0, :cond_2

    goto :goto_1

    :cond_2
    move v0, v3

    :goto_1
    return v0
.end method

.method public isCreatedFromHome()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isHomeQuickSwitch:Z

    return p0
.end method

.method public isTaskListAppeared()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskListAppear:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public move(Landroid/view/MotionEvent;Landroid/graphics/Rect;Z)V
    .locals 8

    const-string v0, "motionEvent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "topDrawnRect"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->latestTopDrawnRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    invoke-direct {p0, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->canMove(Landroid/graphics/Rect;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p3, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->moveTaskToTopDrawnPosition()V

    return-void

    :cond_1
    iget p3, p0, Lcom/honeyspace/gesture/presentation/TaskListContainer;->mActivePointerId:I

    invoke-virtual {p1, p3}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result p3

    const/4 v0, -0x1

    if-ne p3, v0, :cond_2

    const-string p2, "activePointerId changed. Set new activePointerId."

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->onActionDownTouchEvent(Landroid/view/MotionEvent;)V

    return-void

    :cond_2
    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->onActionMoveTouchEvent(Landroid/view/MotionEvent;)V

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "move : "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->scrollScaleUpAnimationHelper:Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;

    invoke-virtual {p3}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->isTaskListScaleApplied()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p3, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p3, v0

    invoke-direct {p0, p3}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->setTaskListScale(F)V

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getLastMotion()F

    move-result v1

    sub-float/2addr v1, v0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v2

    div-float/2addr v1, v2

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getScrollDelta(Landroid/view/MotionEvent;)F

    move-result p1

    add-float/2addr v1, p1

    iget-boolean p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isHomeQuickSwitch:Z

    if-eqz p1, :cond_3

    const p1, 0x3f99999a    # 1.2f

    mul-float/2addr v1, p1

    :cond_3
    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->setLastMotion(F)V

    float-to-int p1, v1

    int-to-float v0, p1

    sub-float v0, v1, v0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getLastMotionReminder()F

    move-result v2

    add-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_4

    float-to-int v0, v2

    int-to-float v3, v0

    sub-float/2addr v2, v3

    invoke-virtual {p0, v2}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->setLastMotionReminder(F)V

    add-int/2addr p1, v0

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getLastMotionReminder()F

    move-result v2

    add-float/2addr v2, v0

    invoke-virtual {p0, v2}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->setLastMotionReminder(F)V

    :goto_0
    const/4 v0, 0x0

    cmpg-float v0, v1, v0

    const/4 v1, 0x1

    if-nez v0, :cond_5

    move p3, v1

    :cond_5
    if-nez p3, :cond_6

    invoke-virtual {p0, v1}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->setIsBeingDragged(Z)V

    iput-boolean v1, p0, Lcom/honeyspace/gesture/presentation/TaskListContainer;->mIsPageInTransition:Z

    iget-object p3, p0, Lcom/honeyspace/gesture/presentation/TaskListContainer;->mOrientationHandler:Lcom/honeyspace/gesture/presentation/PagedOrientationHandler;

    sget-object v0, Lcom/honeyspace/gesture/presentation/PagedOrientationHandler;->VIEW_SCROLL_BY:Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction;

    invoke-interface {p3, p0, v0, p1}, Lcom/honeyspace/gesture/presentation/PagedOrientationHandler;->setPrimary(Ljava/lang/Object;Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction;I)V

    :cond_6
    invoke-direct {p0, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->translateVerticalIfNeeded(Landroid/graphics/Rect;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->updateTaskSceneScale()V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v2

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->updateLeashWithRunningTaskView$default(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FFFZILjava/lang/Object;)V

    return-void
.end method

.method public onActionDownEvent(Landroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "motionEvent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isLaunchTaskRequested:Z

    if-eqz v0, :cond_0

    const-string p1, "LaunchTask started. This touch event will skip."

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isTouchMoving:Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->setOnPageTransitionEndCallback(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->onActionDownTouchEvent(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 0

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->refresh()V

    return-void
.end method

.method public onPageEndTransition()V
    .locals 6

    invoke-super {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->onPageEndTransition()V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onPageEndTransition$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onPageEndTransition$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onScrollChanged(IIII)V
    .locals 6

    invoke-super {p0, p1, p2, p3, p4}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->onScrollChanged(IIII)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onScrollChanged$1;

    const/4 p2, 0x0

    invoke-direct {v3, p0, p1, p3, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onScrollChanged$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;IILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-boolean p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->isHomeQuickSwitch:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getCurrentHomeFadeOutProgress()F

    move-result p2

    invoke-interface {p1, p2}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->homeFadeOutProgress(F)V

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->loadThumbnailDataIfNeeded()V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getPageNearestToCenterOfScreen()I

    move-result p1

    iget p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->centerMostIndex:I

    if-eq p2, p1, :cond_3

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    if-nez p2, :cond_1

    return-void

    :cond_1
    check-cast p2, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getTasks()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_3

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getAppearance()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_2

    goto :goto_0

    :cond_2
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "CenterMostIndex changed. will notify "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->centerMostIndex:I

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskViewMoveListener:Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getTasks()Ljava/util/List;

    move-result-object p1

    const/4 p3, 0x0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/shared/recents/model/Task;

    iget-object p1, p1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget p1, p1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getAppearance()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->onCenterMostTaskViewChanged(II)V

    nop

    :cond_3
    :goto_0
    return-void
.end method

.method public onStartQuickSwitchLaunchTask(FLandroid/view/MotionEvent;)V
    .locals 2

    const-string v0, "motionEvent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onStartQuickSwitchLaunchTask() called with: motionEvent = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/gesture/presentation/TaskListContainer;->mFirstLayout:Z

    if-nez v0, :cond_0

    const-string v0, "onStartQuickSwitchLaunchTask, onLayout completed case."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->startQuickSwitchLaunchTask(FLandroid/view/MotionEvent;)V

    return-void

    :cond_0
    new-instance v0, Lcom/honeyspace/gesture/presentation/d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/honeyspace/gesture/presentation/d;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;I)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->runOnPageScrollsInitialized(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStartQuickSwitchWithThreeFinger(Z)V
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getNextPage()I

    move-result v0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    add-int/2addr v0, p1

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->scrollScaleUpAnimationHelper:Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->startTaskListScaleUpAnimation()V

    new-instance p1, Lcom/honeyspace/gesture/presentation/b;

    invoke-direct {p1, p0, v0, v1}, Lcom/honeyspace/gesture/presentation/b;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;II)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->runOnPageScrollsInitialized(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final reload()V
    .locals 1

    const-string v0, "reload"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->clear()V

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskList:Ljava/util/List;

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->addViewList(Ljava/util/List;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->refresh()V

    return-void
.end method

.method public requestAppearTaskList(ZLandroid/view/MotionEvent;)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    if-nez p1, :cond_0

    const-string p1, "AppearTaskList, without animation"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskListAppear:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p1

    cmpg-float p1, p1, v0

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->taskListAppear:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "Already visible TaskListView, Not need to appear animation."

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_2
    new-instance p1, Lf/e;

    const/16 v0, 0x10

    invoke-direct {p1, v0, p0, p2}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public snapToDestination()V
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getDestinationPage()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getValidSnapToPageIndex(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->snapToPage(I)Z

    return-void
.end method

.method public snapToPageWithVelocity(II)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->getValidSnapToPageIndex(I)I

    move-result p1

    invoke-super {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->snapToPageWithVelocity(II)Z

    move-result p0

    return p0
.end method
