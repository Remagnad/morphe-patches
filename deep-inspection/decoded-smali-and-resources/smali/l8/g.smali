.class public final Ll8/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/HoneySystemController;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public componentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Ljava/lang/String;

.field public globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public h:I

.field public honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeySpaceManagerContainer:Lh8/y2;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public i:Lkotlinx/coroutines/Job;

.field public immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

.field public k:Ljava/lang/ref/WeakReference;

.field public l:Lum/a;

.field public m:Lum/e;

.field public mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public n:Lkotlinx/coroutines/Job;

.field public spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public spaceScope:Lkotlinx/coroutines/CoroutineScope;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public transitionManager:Lcom/honeyspace/transition/ShellTransitionManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, "HoneySystemControllerImpl"

    iput-object p1, p0, Ll8/g;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Landroid/app/Activity;
    .locals 1

    iget-object v0, p0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getActivity()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_2

    :cond_0
    iget-object p0, p0, Ll8/g;->k:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/activity/i;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    move-object v0, p0

    :cond_2
    return-object v0
.end method

.method public final b()Lcom/honeyspace/transition/ShellTransitionManager;
    .locals 0

    iget-object p0, p0, Ll8/g;->transitionManager:Lcom/honeyspace/transition/ShellTransitionManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "transitionManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final cancelTrim()V
    .locals 2

    const-string v0, "cancelTrim"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Ll8/g;->n:Lkotlinx/coroutines/Job;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final clear(Landroid/content/Context;)V
    .locals 9

    const-string v0, "uiContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Landroid/app/Activity;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_3

    iget-object v2, p0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getActivity()Ljava/lang/ref/WeakReference;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    goto :goto_1

    :cond_1
    move-object v2, v1

    :goto_1
    invoke-static {v2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "already changed activity data: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Ll8/g;->k:Ljava/lang/ref/WeakReference;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iput-object v1, p0, Ll8/g;->k:Ljava/lang/ref/WeakReference;

    :cond_2
    return-void

    :cond_3
    const-string v0, "clear"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object v0

    iget-object v2, p0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getActivity()Ljava/lang/ref/WeakReference;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    goto :goto_2

    :cond_4
    move-object v2, v1

    :goto_2
    invoke-virtual {v0, v2}, Lcom/honeyspace/transition/ShellTransitionManager;->unregisterRemoteTransitions(Landroid/app/Activity;)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager;->resetStartingWindowListener()V

    iget-object v0, p0, Ll8/g;->i:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_5

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_5
    iget-object v3, p0, Ll8/g;->spaceScope:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v3, :cond_7

    iget-object v4, p0, Ll8/g;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    if-eqz v4, :cond_6

    const/4 v5, 0x0

    new-instance v6, Ll8/d;

    invoke-direct {v6, p0, p1, v1}, Ll8/d;-><init>(Ll8/g;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_6
    const-string p0, "immediateDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    const-string p0, "spaceScope"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final enableInputConsumer()V
    .locals 0

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->enableInputConsumer()V

    return-void
.end method

.method public final finishGestureTransition(ZZ)V
    .locals 1

    invoke-virtual {p0, p1}, Ll8/g;->setWillFinishToHome(Z)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager;->finishGestureTransition(ZZ)V

    iget-object p0, p0, Ll8/g;->m:Lum/e;

    if-eqz p0, :cond_0

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p2, p1}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final finishRunningTransition(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)V
    .locals 1

    const-string v0, "transition"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->finishRunningTransition(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)V

    return-void
.end method

.method public final getActivityData()Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;
    .locals 0

    iget-object p0, p0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    return-object p0
.end method

.method public final getCurrentRecentTarget()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Ll8/g;->k:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/activity/i;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final getCurrentRootTarget()Landroid/view/View;
    .locals 0

    invoke-virtual {p0}, Ll8/g;->a()Landroid/app/Activity;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final getPipTransaction()Landroid/window/PictureInPictureSurfaceTransaction;
    .locals 0

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getPipTransaction()Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object p0

    return-object p0
.end method

.method public final getScreenshotTask(I)Lcom/android/systemui/shared/recents/model/ThumbnailData;
    .locals 0

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->getScreenshotTask(I)Lcom/android/systemui/shared/recents/model/ThumbnailData;

    move-result-object p0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ll8/g;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final init(Landroid/content/Context;Landroid/view/Window;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "window"

    move-object/from16 v3, p2

    invoke-static {v3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "init"

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v2, v1, Landroid/app/Activity;

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    move-object v2, v4

    :goto_0
    if-eqz v2, :cond_12

    iget-object v5, v0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getActivity()Ljava/lang/ref/WeakReference;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/Activity;

    goto :goto_1

    :cond_1
    move-object v5, v4

    :goto_1
    invoke-static {v5, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/Display;->getDisplayId()I

    move-result v5

    goto :goto_2

    :cond_2
    move v5, v6

    :goto_2
    iput v5, v0, Ll8/g;->h:I

    instance-of v5, v1, Landroidx/lifecycle/LifecycleOwner;

    if-eqz v5, :cond_3

    move-object v5, v1

    check-cast v5, Landroidx/lifecycle/LifecycleOwner;

    goto :goto_3

    :cond_3
    move-object v5, v4

    :goto_3
    const/4 v7, 0x1

    if-eqz v5, :cond_4

    invoke-interface {v5}, Landroidx/lifecycle/LifecycleOwner;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v5

    if-eqz v5, :cond_4

    sget-object v8, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v5, v8}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result v5

    if-ne v5, v7, :cond_4

    move v5, v7

    goto :goto_4

    :cond_4
    move v5, v6

    :goto_4
    const-string v8, "honeySpaceManagerContainer"

    if-eqz v5, :cond_8

    iget-object v5, v0, Ll8/g;->honeySpaceManagerContainer:Lh8/y2;

    if-eqz v5, :cond_7

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v7

    if-eqz v7, :cond_5

    invoke-virtual {v7}, Landroid/view/Display;->getDisplayId()I

    move-result v7

    goto :goto_5

    :cond_5
    move v7, v6

    :goto_5
    iget-object v5, v5, Lh8/y2;->t:Ljava/util/HashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/ref/WeakReference;

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    goto :goto_6

    :cond_6
    move-object v5, v4

    goto :goto_6

    :cond_7
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_8
    move-object v5, v2

    check-cast v5, Landroidx/activity/result/c;

    new-instance v9, Lc/c;

    invoke-direct {v9}, Lc/c;-><init>()V

    new-instance v10, Ll8/b;

    invoke-direct {v10, v0, v6}, Ll8/b;-><init>(Ll8/g;I)V

    invoke-interface {v5, v9, v10}, Landroidx/activity/result/c;->registerForActivityResult(Lc/a;Landroidx/activity/result/b;)Landroidx/activity/result/d;

    move-result-object v13

    const-string v9, "activity as ActivityResu\u2026it)\n                    }"

    invoke-static {v13, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v10, Lc/b;

    invoke-direct {v10}, Lc/b;-><init>()V

    new-instance v11, Ll8/b;

    invoke-direct {v11, v0, v7}, Ll8/b;-><init>(Ll8/g;I)V

    invoke-interface {v5, v10, v11}, Landroidx/activity/result/c;->registerForActivityResult(Lc/a;Landroidx/activity/result/b;)Landroidx/activity/result/d;

    move-result-object v15

    invoke-static {v15, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    new-instance v12, Ljava/lang/ref/WeakReference;

    invoke-direct {v12, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x34

    const/16 v19, 0x0

    move-object v11, v5

    invoke-direct/range {v11 .. v19}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;-><init>(Ljava/lang/ref/WeakReference;Landroidx/activity/result/d;Lum/c;Landroidx/activity/result/d;Lum/c;ZILkotlin/jvm/internal/f;)V

    :goto_6
    iput-object v5, v0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    if-eqz v5, :cond_b

    iget-object v7, v0, Ll8/g;->honeySpaceManagerContainer:Lh8/y2;

    if-eqz v7, :cond_a

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v8

    if-eqz v8, :cond_9

    invoke-virtual {v8}, Landroid/view/Display;->getDisplayId()I

    move-result v6

    :cond_9
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, v7, Lh8/y2;->t:Ljava/util/HashMap;

    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v7, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    :cond_a
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_b
    :goto_7
    iget-object v5, v0, Ll8/g;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz v5, :cond_10

    invoke-virtual {v5}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result v5

    if-nez v5, :cond_e

    iget-object v5, v0, Ll8/g;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz v5, :cond_d

    sget-object v6, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->INSTANCE:Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->getKEY_GLOBAL_SETTING_PORTRAIT_MODE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v6

    invoke-interface {v5, v6}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    new-instance v6, Ll8/e;

    invoke-direct {v6, v0, v4}, Ll8/e;-><init>(Ll8/g;Lkotlin/coroutines/Continuation;)V

    invoke-static {v5, v6}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v5

    iget-object v6, v0, Ll8/g;->spaceScope:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v6, :cond_c

    invoke-static {v5, v6}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object v5

    iput-object v5, v0, Ll8/g;->i:Lkotlinx/coroutines/Job;

    goto :goto_8

    :cond_c
    const-string v0, "spaceScope"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_d
    const-string v0, "globalSettingsDataSource"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_e
    :goto_8
    invoke-virtual/range {p0 .. p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->APP_CLOSE:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    invoke-virtual {v5, v2, v6}, Lcom/honeyspace/transition/ShellTransitionManager;->registerRemoteTransitions(Landroid/app/Activity;Lcom/honeyspace/sdk/transition/ShellTransition$Type;)V

    invoke-virtual/range {p0 .. p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->RECENTS_CLOSE_REGISTER:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    invoke-virtual {v5, v2, v6}, Lcom/honeyspace/transition/ShellTransitionManager;->registerRemoteTransitions(Landroid/app/Activity;Lcom/honeyspace/sdk/transition/ShellTransition$Type;)V

    sget-object v2, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual/range {p2 .. p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    const-string v5, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v3, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v2, v1, v3}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->preLoadIconView(Landroid/content/Context;Landroid/view/ViewGroup;)V

    iget-object v1, v0, Ll8/g;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    if-eqz v1, :cond_f

    invoke-virtual/range {p0 .. p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager;->getTransitionParams()Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAppTransitionDimAndBlurEnabled()Z

    move-result v0

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/transition/ContentsAnimation;->setDimAndBlurAnimEnabled(Z)V

    return-void

    :cond_f
    const-string v0, "honeyScreenManager"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_10
    const-string v0, "spaceInfo"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_11
    new-instance v0, Ljava/lang/ExceptionInInitializerError;

    const-string v1, "already activity was set"

    invoke-direct {v0, v1}, Ljava/lang/ExceptionInInitializerError;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid Activity"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final isLauncherVisible()Z
    .locals 4

    iget-object v0, p0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getActivity()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    instance-of v2, v0, Landroidx/activity/i;

    if-eqz v2, :cond_1

    move-object v1, v0

    check-cast v1, Landroidx/activity/i;

    :cond_1
    const/4 v0, 0x1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroidx/activity/i;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v1

    if-eqz v1, :cond_2

    sget-object v3, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v1, v3}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result v1

    if-ne v1, v0, :cond_2

    move v1, v0

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    if-eqz v1, :cond_3

    sget-object v1, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-virtual {p0, v1}, Ll8/g;->isRunning(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_2

    :cond_3
    move v0, v2

    :goto_2
    return v0
.end method

.method public final isOpenTransitionOnGoing()Z
    .locals 0

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->isOpenTransitionOnGoing()Z

    move-result p0

    return p0
.end method

.method public final isRecentsActivityStarted()Z
    .locals 2

    iget-object p0, p0, Ll8/g;->k:Ljava/lang/ref/WeakReference;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/activity/i;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/activity/i;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object p0

    if-eqz p0, :cond_0

    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p0, v1}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method

.method public final isRecentsVisible()Z
    .locals 4

    iget-object v0, p0, Ll8/g;->k:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/activity/i;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/activity/i;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v3, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v0, v3}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-virtual {p0, v0}, Ll8/g;->isRunning(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    return v1
.end method

.method public final isRunning(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)Z
    .locals 1

    const-string v0, "transition"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Ll8/c;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->isRunningContentsAnimator()Z

    move-result p0

    goto :goto_0

    :cond_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_1
    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->isRunningCloseTransition()Z

    move-result p0

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->isRunningTaskLaunchTransition()Z

    move-result p0

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->isRunningAppLaunchTransition()Z

    move-result p0

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->isRunningGestureTransition()Z

    move-result p0

    :goto_0
    return p0
.end method

.method public final makeShellTransitionOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Landroid/app/ActivityOptions;
    .locals 1

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivityLaunchOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;->getOptions()Landroid/app/ActivityOptions;

    move-result-object p0

    return-object p0
.end method

.method public final onActivityResult(Landroidx/activity/result/a;)V
    .locals 0

    iget-object p0, p0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getIntentCallback()Lum/c;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final onPermissionResult(Ljava/util/Map;)V
    .locals 1

    const-string v0, "result"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getPermissionCallback()Lum/c;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final onProvideKeyboardShortcuts(Landroid/content/Context;ILjava/util/List;)Ljava/util/List;
    .locals 3

    const-string p2, "context"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Ll8/g;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    invoke-interface {p2}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p2

    sget-object v1, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne p2, v1, :cond_1

    iget-object p0, p0, Ll8/g;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result p0

    if-nez p0, :cond_1

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    new-instance p2, Landroid/view/KeyboardShortcutInfo;

    const v0, 0x7f130043

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1d

    const/4 v2, 0x2

    invoke-direct {p2, v0, v1, v2}, Landroid/view/KeyboardShortcutInfo;-><init>(Ljava/lang/CharSequence;II)V

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_1

    invoke-static {p3}, Lgi/k;->j(Ljava/lang/Object;)V

    new-instance p2, Landroid/view/KeyboardShortcutGroup;

    const v0, 0x7f13010b

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Landroid/view/KeyboardShortcutGroup;-><init>(Ljava/lang/CharSequence;Ljava/util/List;)V

    invoke-interface {p3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const-string p0, "spaceInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-object p3

    :cond_2
    const-string p0, "honeyScreenManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final possibleHomeQuickSwitch()Z
    .locals 0

    iget-object p0, p0, Ll8/g;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isNormalHomescreen()Z

    move-result p0

    return p0

    :cond_0
    const-string p0, "honeyScreenManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final requestPermissions([Ljava/lang/String;Lum/c;)V
    .locals 1

    const-string v0, "permissions"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "resultCallback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getPermissionLauncher()Landroidx/activity/result/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/activity/result/d;->a(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->setPermissionCallback(Lum/c;)V

    :cond_0
    return-void
.end method

.method public final runTheRest(Ljava/lang/Runnable;)V
    .locals 1

    const-string v0, "rest"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "runTheRest"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->runTheRest(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final runTrim(Landroid/app/Activity;I)V
    .locals 7

    const-string v0, "activity"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Ll8/g;->spaceScope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v0, 0x0

    if-eqz v1, :cond_1

    iget-object v2, p0, Ll8/g;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    new-instance v4, Ll8/f;

    invoke-direct {v4, p0, p1, p2, v0}, Ll8/f;-><init>(Ll8/g;Landroid/app/Activity;ILkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Ll8/g;->n:Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    const-string p0, "defaultDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1
    const-string p0, "spaceScope"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final setCancelAnimationDelegate()V
    .locals 0

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->setCancelAnimationDelegate()V

    return-void
.end method

.method public final setCloseFloatingTaskbar(Lum/a;)V
    .locals 1

    const-string v0, "action"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Ll8/g;->l:Lum/a;

    iget-object p0, p0, Ll8/g;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneyScreenManager;->setCloseFloatingTaskbar(Lum/a;)V

    return-void

    :cond_0
    const-string p0, "honeyScreenManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final setFinishTaskTransaction(ILandroid/window/PictureInPictureSurfaceTransaction;Landroid/view/SurfaceControl;)V
    .locals 1

    const-string v0, "finishTransaction"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/transition/ShellTransitionManager;->setFinishTaskTransaction(ILandroid/window/PictureInPictureSurfaceTransaction;Landroid/view/SurfaceControl;)V

    return-void
.end method

.method public final setGestureTransitionCallback(Lum/e;)V
    .locals 1

    const-string v0, "action"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Ll8/g;->m:Lum/e;

    return-void
.end method

.method public final setRecentWallpaper(Landroid/graphics/Bitmap;)V
    .locals 1

    const-string v0, "wallpaper"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ll8/g;->k:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/activity/i;

    if-eqz v0, :cond_1

    iget-object p0, p0, Ll8/g;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    if-eqz p0, :cond_0

    invoke-interface {p0, v0, p1}, Lcom/honeyspace/sdk/BackgroundManager;->wallpaperShowAndFadeout(Landroid/content/Context;Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_0
    const-string p0, "backgroundManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public final setRecentsActivity(Landroid/app/Activity;)V
    .locals 1

    const-string v0, "recents"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    check-cast p1, Landroidx/activity/i;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ll8/g;->k:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public final setWillFinishToHome(Z)V
    .locals 0

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->setWillFinishToHome(Z)V

    return-void
.end method

.method public final shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 0

    const-string p0, "activity"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "permission"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Ln0/g;->a:Ljava/lang/Object;

    invoke-static {p1, p2}, Ln0/c;->c(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public final startActivity(Landroid/content/Intent;Lum/c;)V
    .locals 2

    const-string v0, "intent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "startActivity"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "com.android.quickstep.RecentsActivity"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ll8/g;->l:Lum/a;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_1
    if-nez p2, :cond_3

    iget-object p0, p0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getActivity()Ljava/lang/ref/WeakReference;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :cond_2
    return-void

    :cond_3
    iget-object v0, p0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {v0, p2}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->setIntentCallback(Lum/c;)V

    :goto_1
    iget-object p0, p0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getIntentLauncher()Landroidx/activity/result/d;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0, p1}, Landroidx/activity/result/d;->a(Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public final startActivityFromRecents(Lcom/android/systemui/shared/recents/model/Task$TaskKey;Landroid/app/ActivityOptions;)Z
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "activityOptions"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager;->startActivityFromRecents(Lcom/android/systemui/shared/recents/model/Task$TaskKey;Landroid/app/ActivityOptions;)Z

    move-result p0

    return p0
.end method

.method public final startCloseRecents(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V
    .locals 1

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->startCloseRecents(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V

    return-void
.end method

.method public final startCloseTransition(ZLandroid/content/ComponentName;Z[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/RectF;Ljava/lang/Runnable;)V
    .locals 13

    move-object v0, p0

    iget-object v1, v0, Ll8/g;->l:Lum/a;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object v2

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ll8/g;->a()Landroid/app/Activity;

    move-result-object v1

    :goto_0
    move-object v5, v1

    goto :goto_1

    :cond_1
    iget-object v1, v0, Ll8/g;->k:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/activity/i;

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    goto :goto_0

    :goto_1
    move-object v3, p2

    move/from16 v4, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move/from16 v10, p8

    move-object/from16 v11, p9

    move-object/from16 v12, p10

    invoke-virtual/range {v2 .. v12}, Lcom/honeyspace/transition/ShellTransitionManager;->startCloseTransition(Landroid/content/ComponentName;ZLandroid/app/Activity;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/RectF;Ljava/lang/Runnable;)V

    iget-object v0, v0, Ll8/g;->m:Lum/e;

    if-eqz v0, :cond_3

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static/range {p3 .. p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-void
.end method

.method public final startGestureTransition(ZZLandroid/content/Intent;Lcom/honeyspace/sdk/transition/RecentsAnimation;Z)V
    .locals 8

    const-string v0, "intent"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listener"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getActivity()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    move v4, v0

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object v1

    move v2, p1

    move v3, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    invoke-virtual/range {v1 .. v7}, Lcom/honeyspace/transition/ShellTransitionManager;->startGestureTransition(ZZILandroid/content/Intent;Lcom/honeyspace/sdk/transition/RecentsAnimation;Z)V

    iget-object p0, p0, Ll8/g;->m:Lum/e;

    if-eqz p0, :cond_1

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, p1, p2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public final startHomeQuickSwitchAnimation(FZ)V
    .locals 0

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager;->startHomeQuickSwitchAnimation(FZ)V

    return-void
.end method

.method public final startPairActivity(Landroid/os/Message;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Landroid/view/View;)V
    .locals 1

    const-string v0, "message"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/transition/ShellTransitionManager;->startPairActivity(Landroid/os/Message;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Landroid/view/View;)V

    return-void
.end method

.method public final startPipTransition(ZLjava/util/Map;Lum/c;)V
    .locals 1

    const-string v0, "transitionInfo"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "endCallback"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object v0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Ll8/g;->a()Landroid/app/Activity;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Ll8/g;->k:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/activity/i;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v0, p2, p0, p3}, Lcom/honeyspace/transition/ShellTransitionManager;->startPipTransition(Ljava/util/Map;Landroid/app/Activity;Lum/c;)V

    return-void
.end method

.method public final startShellTransition(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V
    .locals 3

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/honeyspace/transition/ShellTransitionManager;->startShellTransition$default(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;ZILjava/lang/Object;)V

    return-void
.end method

.method public final startShellTransitionForShortcut(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Lcom/honeyspace/sdk/source/entity/ShortcutItem;Z)V
    .locals 8

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object v1

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/transition/ShellTransitionManager;->startShellTransitionForShortcut$default(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Lcom/honeyspace/sdk/source/entity/ShortcutItem;ZZILjava/lang/Object;)V

    return-void
.end method

.method public final startSplitTask(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;)V
    .locals 1

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->startSplitTask(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;)V

    return-void
.end method

.method public final startSplitTaskWithoutAnimation(I)V
    .locals 0

    invoke-virtual {p0}, Ll8/g;->b()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->startSplitTaskWithoutAnimation(I)V

    return-void
.end method
