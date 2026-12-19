.class public final Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lfe/c;

.field public final i:Lfe/a;

.field public final j:Lcom/honeyspace/sdk/HoneySystemController;

.field public final k:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final l:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final m:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final n:Lsf/b;

.field public final o:Lcom/honeyspace/recents/OverviewEventHandler;

.field public final p:Lcom/honeyspace/sdk/HoneySharedData;

.field public final q:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final r:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

.field public final s:Ljava/lang/String;

.field public final t:Lmm/j;

.field public final u:I

.field public v:F

.field public w:Z

.field public final x:Ljava/util/concurrent/CopyOnWriteArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lfe/c;Lfe/a;Lcom/honeyspace/sdk/HoneySystemController;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lsf/b;Lcom/honeyspace/recents/OverviewEventHandler;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskDataRepository"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "digitalWellBeingRepository"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemController"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainDispatcher"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionDispatcher"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "subViewsFullscreenProgress"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "overviewEventHandler"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyScreenManager"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "styler"

    invoke-static {p12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->e:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->h:Lfe/c;

    iput-object p3, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->i:Lfe/a;

    iput-object p4, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->j:Lcom/honeyspace/sdk/HoneySystemController;

    iput-object p5, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->k:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p6, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->l:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p7, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p8, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->n:Lsf/b;

    iput-object p9, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->o:Lcom/honeyspace/recents/OverviewEventHandler;

    iput-object p10, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->p:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p11, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->q:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p12, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->r:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    const-string p2, "TaskViewModel"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->s:Ljava/lang/String;

    new-instance p2, Lhc/c;

    const/16 p3, 0x1b

    invoke-direct {p2, p3, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->t:Lmm/j;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070635

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->u:I

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->x:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method public static final a(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p2, Lue/w0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lue/w0;

    iget v1, v0, Lue/w0;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lue/w0;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lue/w0;

    invoke-direct {v0, p0, p2}, Lue/w0;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lue/w0;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lue/w0;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object v1, v0, Lue/w0;->e:Ljava/util/ArrayList;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object p2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_APP_LOCK()Z

    move-result p2

    const/4 v2, 0x0

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->t:Lmm/j;

    invoke-virtual {p2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;->getAppLockEnabled()Z

    move-result p2

    if-eqz p2, :cond_3

    move p2, v3

    goto :goto_1

    :cond_3
    move p2, v2

    :goto_1
    new-instance v4, Lue/y0;

    const/4 v5, 0x0

    invoke-direct {v4, p1, p2, p0, v5}, Lue/y0;-><init>(Ljava/util/List;ZLcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    iget-boolean v4, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->w:Z

    if-eqz v4, :cond_4

    const-string v2, "updateThumbnail with gesture screenshotTask"

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v2, Lue/z0;

    invoke-direct {v2, p0, p1, v5}, Lue/z0;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    goto :goto_2

    :cond_4
    iget v4, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->v:F

    iget v6, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->u:I

    int-to-float v6, v6

    cmpl-float v4, v4, v6

    if-lez v4, :cond_5

    move v2, v3

    :cond_5
    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->h:Lfe/c;

    check-cast v4, Lce/j;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v6, "taskList"

    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Lce/i;

    invoke-direct {v6, p1, v4, v2, v5}, Lce/i;-><init>(Ljava/util/List;Lce/j;ZLkotlin/coroutines/Continuation;)V

    invoke-static {v6}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    :goto_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Lue/x0;

    invoke-direct {v4, p0, v5}, Lue/x0;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p2, v4}, Lkotlinx/coroutines/flow/FlowKt;->zip(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    new-instance p1, Lq4/e;

    const/16 p2, 0x18

    invoke-direct {p1, p2, v2}, Lq4/e;-><init>(ILjava/lang/Object;)V

    iput-object v2, v0, Lue/w0;->e:Ljava/util/ArrayList;

    iput v3, v0, Lue/w0;->j:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_6

    goto :goto_3

    :cond_6
    move-object v1, v2

    :goto_3
    return-object v1
.end method

.method public static final b(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/android/systemui/shared/recents/model/Task;Landroid/content/pm/ActivityInfo;)Ljava/lang/String;
    .locals 4

    sget-object v0, Lre/e;->a:Ljava/util/regex/Pattern;

    iget-object v0, p1, Lcom/android/systemui/shared/recents/model/Task;->taskDescription:Landroid/app/ActivityManager$TaskDescription;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/ActivityManager$TaskDescription;->getLabel()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    const-string v0, ""

    :cond_1
    invoke-static {v0}, Lre/e;->a(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->e:Landroid/content/Context;

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lre/e;->a(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    iget-object p2, p2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-static {p2}, Lre/e;->a(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    iget-object v1, p1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v1, v1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    sget-object v2, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/UserHandleWrapper;->getMyUserId()I

    move-result v3

    if-eq v1, v3, :cond_3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    iget-object p1, p1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget p1, p1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-virtual {v2, p1}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Landroid/content/pm/PackageManager;->getUserBadgedLabel(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_3
    move-object p0, p2

    :goto_1
    invoke-static {p2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const/4 p1, 0x0

    invoke-static {p2, v0, p1}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    const-string p1, " "

    invoke-static {p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_5
    :goto_2
    return-object p0
.end method


# virtual methods
.method public final c(F)V
    .locals 6

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lue/a1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lue/a1;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;FLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final d(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Ljava/lang/Runnable;)V
    .locals 15

    move-object v7, p0

    move-object/from16 v5, p1

    const-string v0, "info"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getTasks()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "launchTask, tasks = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getTasks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v8, 0x0

    if-ne v0, v1, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getTasks()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->j:Lcom/honeyspace/sdk/HoneySystemController;

    invoke-interface {v0, v5}, Lcom/honeyspace/sdk/HoneySystemController;->makeShellTransitionOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Landroid/app/ActivityOptions;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getFreezeTaskList()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v3}, Lcom/android/systemui/shared/launcher/ActivityOptionsCompat;->setFreezeRecentTasksList(Landroid/app/ActivityOptions;)Landroid/app/ActivityOptions;

    :cond_0
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    iget-object v10, v7, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v11, 0x0

    new-instance v12, Lue/d1;

    const/4 v6, 0x0

    move-object v0, v12

    move-object v1, p0

    move-object/from16 v4, p2

    move-object/from16 v5, p1

    invoke-direct/range {v0 .. v6}, Lue/d1;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/android/systemui/shared/recents/model/Task;Landroid/app/ActivityOptions;Ljava/lang/Runnable;Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_1
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iget-object v1, v7, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lue/f1;

    invoke-direct {v3, p0, v5, v8}, Lue/f1;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_0
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    iget-object v10, v7, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->l:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v11, 0x0

    new-instance v12, Lue/b1;

    invoke-direct {v12, p0, v8}, Lue/b1;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->s:Ljava/lang/String;

    return-object p0
.end method
