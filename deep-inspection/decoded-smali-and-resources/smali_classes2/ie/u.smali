.class public final Lie/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lie/o;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final h:Lsf/b;

.field public final i:Landroid/content/Context;

.field public final j:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final k:Ljava/lang/String;

.field public final l:Lmm/j;

.field public m:Lie/f;

.field public n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public o:I

.field public final p:Lkotlinx/coroutines/flow/MutableSharedFlow;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineDispatcher;Lsf/b;Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "immediateDispatcher"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "subViewsFullscreenProgress"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenManager"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lie/u;->e:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p2, p0, Lie/u;->h:Lsf/b;

    iput-object p3, p0, Lie/u;->i:Landroid/content/Context;

    iput-object p4, p0, Lie/u;->j:Lcom/honeyspace/sdk/HoneyScreenManager;

    const-string p1, "GestureRecentViewControllerImpl"

    iput-object p1, p0, Lie/u;->k:Ljava/lang/String;

    new-instance p1, Lhc/c;

    const/16 p2, 0x15

    invoke-direct {p1, p2, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lie/u;->l:Lmm/j;

    const/4 p1, -0x1

    iput p1, p0, Lie/u;->o:I

    const/4 p1, 0x7

    const/4 p2, 0x0

    const/4 p3, 0x0

    invoke-static {p2, p2, p3, p1, p3}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    iput-object p1, p0, Lie/u;->p:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-void
.end method


# virtual methods
.method public final a(F)V
    .locals 8

    iget-object v0, p0, Lie/u;->m:Lie/f;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lie/p;

    invoke-direct {v5, p0, p1, v1}, Lie/p;-><init>(Lie/u;FLkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    const-string p0, "rv"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final b()I
    .locals 0

    iget-object p0, p0, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz p0, :cond_0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->a0:I

    return p0

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final c()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->f0:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final d()I
    .locals 0

    iget-object p0, p0, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz p0, :cond_0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->b0:I

    return p0

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final e()V
    .locals 9

    iget-object v0, p0, Lie/u;->m:Lie/f;

    const-string v1, "rv"

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lie/u;->m:Lie/f;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    iget-object v4, p0, Lie/u;->e:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v5, 0x0

    new-instance v6, Lie/r;

    invoke-direct {v6, p0, v2}, Lie/r;-><init>(Lie/u;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final f()V
    .locals 7

    iget-object v0, p0, Lie/u;->m:Lie/f;

    const/4 v1, 0x0

    const-string v2, "rv"

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    iget-object v4, p0, Lie/u;->m:Lie/f;

    if-eqz v4, :cond_c

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result v4

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    iget-object v5, p0, Lie/u;->m:Lie/f;

    if-eqz v5, :cond_b

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_3

    invoke-virtual {p0}, Lie/u;->d()I

    move-result v5

    if-lt v5, v4, :cond_2

    goto :goto_2

    :cond_2
    move v3, v6

    :cond_3
    :goto_2
    invoke-virtual {p0}, Lie/u;->e()V

    invoke-virtual {p0}, Lie/u;->d()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "initScroll() => canScrollToNext: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", itemCount: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", targetPosition: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v3, :cond_5

    invoke-virtual {p0}, Lie/u;->d()I

    move-result v0

    iget-object v3, p0, Lie/u;->m:Lie/f;

    if-eqz v3, :cond_4

    invoke-virtual {v3, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    goto :goto_3

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    :goto_3
    iget-object v0, p0, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz v0, :cond_a

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->e0:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lie/u;->m:Lie/f;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->isInTouchMode()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->requestFocusFromTouch()Z

    :cond_6
    new-instance v3, Lcom/honeyspace/ui/common/widget/a;

    const/16 v4, 0x9

    invoke-direct {v3, v4, v0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_4

    :cond_7
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_8
    :goto_4
    iget-object v0, p0, Lie/u;->m:Lie/f;

    if-eqz v0, :cond_9

    new-instance v1, Lcom/honeyspace/ui/common/widget/a;

    const/16 v2, 0xa

    invoke-direct {v1, v2, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_9
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_a
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_b
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_c
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_d
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final g()V
    .locals 3

    const-string v0, "onEnterAnimationCompleted."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lie/u;->a(F)V

    iget-object v0, p0, Lie/u;->m:Lie/f;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->p(Z)V

    invoke-virtual {p0, v1}, Lie/u;->h(I)V

    invoke-virtual {p0}, Lie/u;->c()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    sget-object p0, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_SWIPE_TO_RECENTS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/performance/JankWrapper;->end(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    return-void

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "rv"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lie/u;->k:Ljava/lang/String;

    return-object p0
.end method

.method public final h(I)V
    .locals 0

    iget-object p0, p0, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz p0, :cond_0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->a0:I

    return-void

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final i(Ljava/util/List;Ljava/util/List;Lum/a;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "thumbnailDataList"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "taskIdList"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    :cond_0
    iget-object v3, v0, Lie/u;->m:Lie/f;

    const/4 v4, 0x0

    const-string v5, "rv"

    if-eqz v3, :cond_4

    const/4 v6, 0x0

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-virtual {v3, v7}, Lie/f;->m(I)Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "taskIdList = "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", taskView = "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v2, 0x1

    if-eqz v3, :cond_2

    iget-object v7, v0, Lie/u;->l:Lmm/j;

    invoke-virtual {v7}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTaskSceneView()Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    move-result-object v7

    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v1, v9}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/systemui/shared/recents/model/ThumbnailData;

    new-instance v10, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;

    invoke-direct {v10, v9}, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;-><init>(Lcom/android/systemui/shared/recents/model/ThumbnailData;)V

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance v1, Lie/t;

    invoke-direct {v1, v3, v6}, Lie/t;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;I)V

    new-instance v9, Lie/t;

    invoke-direct {v9, v3, v2}, Lie/t;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;I)V

    invoke-virtual {v7, v8, v1, v9}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setSceneData(Ljava/util/List;Lum/a;Lum/a;)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    sget-object v10, Lcom/honeyspace/ui/common/util/ViewUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/ViewUtils;

    iget-object v11, v0, Lie/u;->m:Lie/f;

    if-eqz v11, :cond_3

    new-instance v12, Lcom/honeyspace/transition/delegate/d;

    move-object/from16 v0, p3

    invoke-direct {v12, v2, v0}, Lcom/honeyspace/transition/delegate/d;-><init>(ILum/a;)V

    const/4 v13, 0x0

    const/4 v14, 0x4

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lcom/honeyspace/ui/common/util/ViewUtils;->postFrameDrawn$default(Lcom/honeyspace/ui/common/util/ViewUtils;Landroid/view/View;Ljava/lang/Runnable;Ljava/util/function/BooleanSupplier;ILjava/lang/Object;)Z

    return-void

    :cond_3
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_4
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method
