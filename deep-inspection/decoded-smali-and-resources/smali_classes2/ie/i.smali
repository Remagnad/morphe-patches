.class public final Lie/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lie/n;

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

.field public final synthetic j:Lie/o;


# direct methods
.method public constructor <init>(Lie/n;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lie/o;)V
    .locals 0

    iput-object p1, p0, Lie/i;->e:Lie/n;

    iput-object p2, p0, Lie/i;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput-object p3, p0, Lie/i;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iput-object p4, p0, Lie/i;->j:Lie/o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/source/entity/GestureEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    instance-of v0, p2, Lie/h;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lie/h;

    iget v1, v0, Lie/h;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lie/h;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lie/h;

    invoke-direct {v0, p0, p2}, Lie/h;-><init>(Lie/i;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lie/h;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lie/h;->j:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const-string v4, "rv"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v8, "recentViewController"

    const/4 v9, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v9, :cond_1

    iget-object p0, v0, Lie/h;->e:Lie/i;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/ToggleHomeToRecents;

    iget-object v2, p0, Lie/i;->e:Lie/n;

    if-eqz p2, :cond_9

    const-string p1, "send OverviewToggleOnHomeTop"

    invoke-static {v2, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v2}, Lie/n;->a()Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySpaceManager;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p1

    const-string p2, "OverviewToggleOnHomeTop"

    invoke-static {p1, p2}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    if-eqz p1, :cond_3

    iput-object p0, v0, Lie/h;->e:Lie/i;

    iput v9, v0, Lie/h;->j:I

    invoke-interface {p1, v3, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    iget-object p1, p0, Lie/i;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    invoke-virtual {p1, v5}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->p(Z)V

    iget-object p1, p0, Lie/i;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p2, "updateHomeIsOnTop: true"

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p2, p1, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->V:Landroidx/lifecycle/MutableLiveData;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object p0, p0, Lie/i;->e:Lie/n;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p2, "prepareToggleRecentsView"

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p2, p0, Lie/n;->j:Lie/o;

    if-eqz p2, :cond_8

    check-cast p2, Lie/u;

    invoke-virtual {p2, v9}, Lie/u;->h(I)V

    invoke-virtual {p0}, Lie/n;->b()I

    move-result v0

    iput v0, p2, Lie/u;->o:I

    iget-object v0, p2, Lie/u;->m:Lie/f;

    if-eqz v0, :cond_7

    iget-object v0, v0, Lie/f;->e:Lne/a;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lne/a;->e()V

    :cond_4
    iget-object v0, p2, Lie/u;->m:Lie/f;

    if-eqz v0, :cond_6

    invoke-virtual {v0, v5}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    invoke-virtual {p2, v7}, Lie/u;->a(F)V

    iget-object p0, p0, Lie/n;->e:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->h(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->m()V

    new-array p1, v9, [Ljava/lang/Object;

    sget-object p2, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->INSTANCE:Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;

    invoke-virtual {p2, p0}, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->isDefaultHome(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_5

    const-string p2, "OneUIHome"

    goto :goto_2

    :cond_5
    const-string p2, "OtherLaunchers"

    :goto_2
    aput-object p2, p1, v5

    const-string p2, "context"

    invoke-static {p0, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Ltf/d;

    invoke-direct {p2, p0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p0, Ltf/a;

    invoke-direct {p0}, Ltf/a;-><init>()V

    const-string v0, "Enter recents"

    iput-object v0, p0, Ltf/a;->a:Ljava/lang/String;

    iput-object p1, p0, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {p2, p0}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    goto/16 :goto_a

    :cond_6
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_7
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_8
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_9
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/ScreenshotTask;

    iget-object v0, p0, Lie/i;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v1, p0, Lie/i;->j:Lie/o;

    if-eqz p2, :cond_b

    move-object p0, p1

    check-cast p0, Lcom/honeyspace/sdk/source/entity/ScreenshotTask;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ScreenshotTask;->isPreloadData()Z

    move-result p2

    if-eqz p2, :cond_a

    iget-object p2, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->x:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ScreenshotTask;->getThumbnailDataList()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ScreenshotTask;->getTaskIdList()Ljava/util/List;

    move-result-object p0

    sget-object p2, Lf9/y1;->D:Lf9/y1;

    check-cast v1, Lie/u;

    invoke-virtual {v1, p1, p0, p2}, Lie/u;->i(Ljava/util/List;Ljava/util/List;Lum/a;)V

    goto/16 :goto_a

    :cond_a
    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ScreenshotTask;->getThumbnailDataList()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ScreenshotTask;->getTaskIdList()Ljava/util/List;

    move-result-object p0

    new-instance p2, Lhc/c;

    const/16 v0, 0x13

    invoke-direct {p2, v0, v2}, Lhc/c;-><init>(ILjava/lang/Object;)V

    check-cast v1, Lie/u;

    invoke-virtual {v1, p1, p0, p2}, Lie/u;->i(Ljava/util/List;Ljava/util/List;Lum/a;)V

    goto/16 :goto_a

    :cond_b
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;

    const-string v10, "viewModel"

    const/4 v11, 0x3

    iget-object p0, p0, Lie/i;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    const/4 v12, 0x2

    if-eqz p2, :cond_18

    check-cast p1, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->getHomeIsOnTop()Z

    move-result p2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "updateHomeIsOnTop: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->V:Landroidx/lifecycle/MutableLiveData;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->getTaskList()Ljava/util/List;

    move-result-object p0

    check-cast v1, Lie/u;

    iget-object p2, v1, Lie/u;->m:Lie/f;

    if-eqz p2, :cond_17

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "loadTaskList() childCount: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p2, v1, Lie/u;->m:Lie/f;

    if-eqz p2, :cond_16

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    if-lez p2, :cond_d

    iget-object p2, v1, Lie/u;->m:Lie/f;

    if-eqz p2, :cond_c

    invoke-virtual {p2, v5}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    goto :goto_3

    :cond_c
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_d
    :goto_3
    iget-object p2, v1, Lie/u;->m:Lie/f;

    if-eqz p2, :cond_15

    invoke-virtual {p2, v7}, Lie/f;->b(F)V

    iget-object p2, v1, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz p2, :cond_14

    invoke-static {p2, p0, v5, v12}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->l(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Ljava/util/List;II)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->getRequestFocus()Z

    move-result p0

    iget-object p2, v1, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz p2, :cond_13

    iput-boolean p0, p2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->e0:Z

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isEnterFromHomeQuickSwitch()Z

    move-result p0

    if-eqz p0, :cond_e

    invoke-virtual {v1}, Lie/u;->e()V

    :cond_e
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->getFromSettings()Z

    move-result p0

    if-eqz p0, :cond_f

    goto :goto_4

    :cond_f
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isToggle()Z

    move-result p0

    if-eqz p0, :cond_10

    move v5, v9

    goto :goto_4

    :cond_10
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;->isEnterFromHomeQuickSwitch()Z

    move-result p0

    if-eqz p0, :cond_11

    move v5, v11

    goto :goto_4

    :cond_11
    move v5, v12

    :goto_4
    invoke-virtual {v1, v5}, Lie/u;->h(I)V

    iget-object p0, v1, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz p0, :cond_12

    const/4 p1, -0x1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->v0:I

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    iget-object v8, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->n:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v9, 0x0

    new-instance v10, Lue/m0;

    invoke-direct {v10, p0, v6}, Lue/m0;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x2

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto/16 :goto_a

    :cond_12
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_13
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_14
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_15
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_16
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_17
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_18
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/InitEnterWithGesture;

    if-eqz p2, :cond_19

    check-cast v1, Lie/u;

    invoke-virtual {v1, v12}, Lie/u;->h(I)V

    invoke-virtual {v1}, Lie/u;->b()I

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Set enter with Gesture "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_a

    :cond_19
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/GestureTaskListViewAppeared;

    if-eqz p2, :cond_1b

    check-cast p1, Lcom/honeyspace/sdk/source/entity/GestureTaskListViewAppeared;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/GestureTaskListViewAppeared;->isAppear()Z

    move-result p0

    if-eqz p0, :cond_1a

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/GestureTaskListViewAppeared;->getHomeIsOnTop()Z

    move-result p0

    if-nez p0, :cond_1a

    move v5, v9

    :cond_1a
    iput-boolean v5, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->w:Z

    goto/16 :goto_a

    :cond_1b
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;

    if-eqz p2, :cond_25

    check-cast p1, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->getTargetTaskAdapterPosition()I

    move-result p0

    check-cast v1, Lie/u;

    iget-object p2, v1, Lie/u;->m:Lie/f;

    if-eqz p2, :cond_24

    instance-of p2, p2, Lie/y1;

    if-eqz p2, :cond_1d

    iget-object p0, v1, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz p0, :cond_1c

    iput v5, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->b0:I

    goto :goto_5

    :cond_1c
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_1d
    invoke-virtual {v1}, Lie/u;->d()I

    move-result p2

    if-eq p2, p0, :cond_1e

    invoke-virtual {v1}, Lie/u;->d()I

    move-result p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "updateTargetPosition, position has changed "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " to "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Lie/u;->c()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p2, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_1e
    iget-object p2, v1, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz p2, :cond_23

    iput p0, p2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->b0:I

    :goto_5
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->isToggle()Z

    move-result p0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "gotoRecents : "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, v2, Lie/n;->k:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz p1, :cond_22

    iget-object p1, v2, Lie/n;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->h(Landroid/content/Context;)V

    iget-object p1, v2, Lie/n;->j:Lie/o;

    if-eqz p1, :cond_21

    check-cast p1, Lie/u;

    invoke-virtual {p1}, Lie/u;->b()I

    move-result p2

    if-ne p2, v11, :cond_1f

    goto :goto_7

    :cond_1f
    invoke-virtual {v2}, Lie/n;->b()I

    move-result p2

    iput p2, p1, Lie/u;->o:I

    if-eqz p0, :cond_20

    goto :goto_6

    :cond_20
    move v9, v12

    :goto_6
    invoke-virtual {p1, v9}, Lie/u;->h(I)V

    :goto_7
    invoke-virtual {v2}, Lie/n;->d()V

    goto/16 :goto_a

    :cond_21
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_22
    const-string p0, "taskListViewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_23
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_24
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_25
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/RecentsAnimationCanceled;

    if-eqz p2, :cond_26

    check-cast v1, Lie/u;

    invoke-virtual {v1}, Lie/u;->b()I

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "RecentsAnimation has canceled. "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Lie/u;->g()V

    iput-boolean v5, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->w:Z

    iget-object p0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->x:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    goto :goto_a

    :cond_26
    instance-of p1, p1, Lcom/honeyspace/sdk/source/entity/RecentsAnimationFinished;

    if-eqz p1, :cond_2b

    const-string p1, "RecentsAnimationFinished."

    invoke-static {v2, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean v5, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->w:Z

    iget-object p1, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->x:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->f()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_2b

    check-cast v1, Lie/u;

    iget-object p0, v1, Lie/u;->m:Lie/f;

    if-eqz p0, :cond_2a

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_27
    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iget-object p2, v1, Lie/u;->m:Lie/f;

    if-eqz p2, :cond_29

    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object p1

    instance-of p2, p1, Lse/r;

    if-eqz p2, :cond_28

    check-cast p1, Lse/r;

    goto :goto_9

    :cond_28
    move-object p1, v6

    :goto_9
    if-eqz p1, :cond_27

    invoke-virtual {p1}, Lse/r;->w()Z

    move-result p2

    new-instance v0, Lhc/c;

    const/16 v2, 0x14

    invoke-direct {v0, v2, p1}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {p2, v0}, Lcom/honeyspace/common/utils/BooleanExtensionKt;->else(ZLum/a;)Z

    goto :goto_8

    :cond_29
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_2a
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_2b
    :goto_a
    return-object v3
.end method

.method public final bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/GestureEvent;

    invoke-virtual {p0, p1, p2}, Lie/i;->a(Lcom/honeyspace/sdk/source/entity/GestureEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
