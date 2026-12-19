.class public final Lcom/honeyspace/gesture/utils/LaunchTaskHelper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final honeySpaceManagerContainer$delegate:Lmm/d;

.field private honeySpaceManagerContainerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lh8/y2;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySystemController$delegate:Lmm/d;

.field private final mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final tag:Ljava/lang/String;

.field private final transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Ljavax/inject/Provider;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Ljavax/inject/Provider<",
            "Lh8/y2;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "mainDispatcher"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceManagerContainerProvider"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p2, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p3, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->honeySpaceManagerContainerProvider:Ljavax/inject/Provider;

    const-string p1, "LaunchTaskHelper"

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->tag:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$honeySpaceManagerContainer$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$honeySpaceManagerContainer$2;-><init>(Lcom/honeyspace/gesture/utils/LaunchTaskHelper;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->honeySpaceManagerContainer$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$honeySystemController$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$honeySystemController$2;-><init>(Lcom/honeyspace/gesture/utils/LaunchTaskHelper;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->honeySystemController$delegate:Lmm/d;

    return-void
.end method

.method public static final synthetic access$getHoneySpaceManagerContainerProvider$p(Lcom/honeyspace/gesture/utils/LaunchTaskHelper;)Ljavax/inject/Provider;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->honeySpaceManagerContainerProvider:Ljavax/inject/Provider;

    return-object p0
.end method

.method public static final synthetic access$getHoneySystemController(Lcom/honeyspace/gesture/utils/LaunchTaskHelper;)Lcom/honeyspace/sdk/HoneySystemController;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->getHoneySystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getMainDispatcher$p(Lcom/honeyspace/gesture/utils/LaunchTaskHelper;)Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-object p0
.end method

.method private final getGestureQuickSwitchLaunchTaskInfo(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;FLjava/util/List;Ljava/util/List;Ljava/util/List;Lum/a;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneView;",
            "F",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;",
            "Lum/a;",
            ")",
            "Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;"
        }
    .end annotation

    new-instance p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    invoke-direct {p0}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;-><init>()V

    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->TASK_LAUNCH:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    invoke-virtual {p0, v0}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setAnimate(Z)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getTasks()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setTask(Ljava/util/List;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setCornerRadius(F)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    sget-object p2, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$getGestureQuickSwitchLaunchTaskInfo$taskInfo$1;->INSTANCE:Lcom/honeyspace/gesture/utils/LaunchTaskHelper$getGestureQuickSwitchLaunchTaskInfo$taskInfo$1;

    invoke-virtual {p0, p2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setProgressCallback(Lum/c;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setThumbnailRect(Ljava/util/List;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    invoke-virtual {p0, p4}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setThumbnailInsets(Ljava/util/List;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    invoke-virtual {p0, p5}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setSourceBounds(Ljava/util/List;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setFreezeTaskList(Z)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    invoke-virtual {p0, p6}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setEndCallBack(Lum/a;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getTasks()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ne p3, p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object p1

    invoke-virtual {p0, v0}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setSplitPosition(I)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/util/SplitBounds;->getSplitRatio()F

    move-result p2

    invoke-virtual {p0, p2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setSplitRatio(F)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setCellPosition(I)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellRatio()F

    move-result p2

    invoke-virtual {p0, p2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setCellRatio(F)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setStackedVertically(Z)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private final getHoneySystemController()Lcom/honeyspace/sdk/HoneySystemController;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->honeySystemController$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySystemController;

    return-object p0
.end method

.method private final launchSingleTask(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Lum/a;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getTasks()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v0, v3, Lcom/android/systemui/shared/recents/model/Task;->topActivity:Landroid/content/ComponentName;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "launchSingleTask from gesture : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->getHoneySystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/honeyspace/sdk/HoneySystemController;->makeShellTransitionOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Landroid/app/ActivityOptions;

    move-result-object v4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getFreezeTaskList()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {v4}, Lcom/android/systemui/shared/launcher/ActivityOptionsCompat;->setFreezeRecentTasksList(Landroid/app/ActivityOptions;)Landroid/app/ActivityOptions;

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v7, 0x0

    new-instance v8, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;

    const/4 v6, 0x0

    move-object v1, v8

    move-object v2, p0

    move-object v5, p2

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;-><init>(Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/android/systemui/shared/recents/model/Task;Landroid/app/ActivityOptions;Lum/a;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    move-object v5, p1

    move-object v6, v0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final launchSplitTask(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Lum/a;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getTasks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "launchSplitTask from gesture : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSplitTask$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, p2, v0}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSplitTask$1;-><init>(Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Lum/a;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final getHoneySpaceManagerContainer()Lh8/y2;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->honeySpaceManagerContainer$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-honeySpaceManagerContainer>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lh8/y2;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final launchTask(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;Lum/a;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneView;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "taskSceneView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "finishCallback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSceneStateInfo()Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getShrinkCornerRadius()Lum/a;

    move-result-object v1

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v4

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getLaunchSrcBounds()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/gesture/utils/LaunchTaskHelperKt;->sortToGroupTaskBy(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;)Ljava/util/List;

    move-result-object v1

    new-instance v5, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v3

    const-string v6, "taskSceneView.rootView"

    invoke-static {v3, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, p1, v3}, Lcom/honeyspace/gesture/utils/LaunchTaskHelperKt;->getAbsoluteRect(Landroid/graphics/RectF;Landroid/view/View;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getLaunchClipInsets()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/gesture/utils/LaunchTaskHelperKt;->sortToGroupTaskBy(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/gesture/utils/LaunchTaskHelperKt;->toRect(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getLaunchDestBounds()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/utils/LaunchTaskHelperKt;->sortToGroupTaskBy(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/gesture/utils/LaunchTaskHelperKt;->toRect(Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    move-object v2, p0

    move-object v3, p1

    move-object v8, p2

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->getGestureQuickSwitchLaunchTaskInfo(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;FLjava/util/List;Ljava/util/List;Ljava/util/List;Lum/a;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getTasks()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    sget-object p2, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchTask$1;->INSTANCE:Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchTask$1;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->launchSingleTask(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Lum/a;)V

    goto :goto_1

    :cond_1
    sget-object p2, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchTask$2;->INSTANCE:Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchTask$2;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->launchSplitTask(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Lum/a;)V

    :goto_1
    return-void
.end method
