.class public final Lse/w;
.super Lse/r;
.source "SourceFile"

# interfaces
.implements Lte/d;
.implements Lte/c;
.implements Lte/e;
.implements Lte/a;
.implements Lte/b;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final m:Lde/s;

.field public final n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

.field public final o:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public final synthetic p:Lte/d;

.field public final synthetic q:Lte/c;

.field public final synthetic r:Lte/e;

.field public final synthetic s:Lte/a;

.field public final synthetic t:Lte/b;

.field public final u:Ljava/lang/String;

.field public v:Lee/b;

.field public final w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

.field public final x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

.field public final y:Landroid/widget/TextView;

.field public final z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;


# direct methods
.method public constructor <init>(Lde/s;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILqh/a;Lie/r0;Lie/r0;Lie/r0;Lqh/a;)V
    .locals 1

    const-string v0, "lifecycleOwner"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskViewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskListViewModel"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskLockDelegator"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskIconDelegator"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskSceneDelegator"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "digitalWellBeingDelegator"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scrollProgressDelegator"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lse/r;-><init>(Landroidx/databinding/ViewDataBinding;)V

    iput-object p1, p0, Lse/w;->m:Lde/s;

    iput-object p3, p0, Lse/w;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iput-object p4, p0, Lse/w;->o:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput-object p6, p0, Lse/w;->p:Lte/d;

    iput-object p7, p0, Lse/w;->q:Lte/c;

    iput-object p8, p0, Lse/w;->r:Lte/e;

    iput-object p9, p0, Lse/w;->s:Lte/a;

    iput-object p10, p0, Lse/w;->t:Lte/b;

    const-string p6, "VerticalListTaskViewHolder"

    iput-object p6, p0, Lse/w;->u:Ljava/lang/String;

    iget-object p6, p1, Lde/s;->l:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const-string p7, "binding.taskView"

    invoke-static {p6, p7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p6, p0, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    iget-object p6, p1, Lde/s;->h:Landroid/view/View;

    const-string p7, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskIconView"

    invoke-static {p6, p7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p6, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    iput-object p6, p0, Lse/w;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    iget-object p7, p1, Lde/s;->i:Landroid/widget/TextView;

    const-string p8, "binding.label"

    invoke-static {p7, p8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p7, p0, Lse/w;->y:Landroid/widget/TextView;

    iget-object p7, p1, Lde/s;->k:Landroid/view/View;

    const-string p8, "null cannot be cast to non-null type com.honeyspace.ui.common.taskScene.TaskSceneView"

    invoke-static {p7, p8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p7, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    iput-object p7, p0, Lse/w;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    iget-object p7, p1, Lde/s;->e:Lde/c;

    iget-object p7, p7, Lde/c;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    const-string p8, "binding.digitalWellBeing.banner"

    invoke-static {p7, p8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p1, p4}, Lde/s;->d(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V

    invoke-virtual {p1, p3}, Lde/s;->e(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;)V

    iget-object p1, p1, Lde/s;->j:Landroidx/databinding/ViewStubProxy;

    const-string p3, "binding.taskLockStub"

    invoke-static {p1, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p3, Ljc/c0;->z:Ljc/c0;

    invoke-virtual {p0, p1, p2, p3}, Lse/w;->g(Landroidx/databinding/ViewStubProxy;Landroidx/lifecycle/LifecycleOwner;Lum/c;)V

    invoke-virtual {p0, p7, p5}, Lse/w;->c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;I)V

    invoke-virtual {p0}, Lse/r;->u()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneCoordinate()Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p0

    float-to-int p0, p0

    invoke-virtual {p7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of p2, p1, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz p2, :cond_0

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    iput p0, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/16 p0, 0x55

    iput p0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {p7, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    const/4 p0, 0x0

    invoke-virtual {p6, p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;->setScrollableWhenShowTaskMenu(Z)V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/lifecycle/MutableLiveData;Ljava/lang/String;Ljava/lang/CharSequence;)V
    .locals 1

    const-string v0, "descriptionData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "format"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/w;->p:Lte/d;

    invoke-interface {p0, p1, p2, p3}, Lte/d;->a(Landroidx/lifecycle/MutableLiveData;Ljava/lang/String;Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final b(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;I)V
    .locals 1

    const-string v0, "taskScene"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/w;->r:Lte/e;

    invoke-interface {p0, p1, p2}, Lte/e;->b(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;I)V

    return-void
.end method

.method public final c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;I)V
    .locals 0

    iget-object p0, p0, Lse/w;->s:Lte/a;

    invoke-interface {p0, p1, p2}, Lte/a;->c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;I)V

    return-void
.end method

.method public final d(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;III)V
    .locals 1

    const-string v0, "taskIcon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/w;->q:Lte/c;

    invoke-interface {p0, p1, p2, p3, p4}, Lte/c;->d(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;III)V

    return-void
.end method

.method public final e(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;I)V
    .locals 1

    const-string v0, "taskScene"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/w;->r:Lte/e;

    invoke-interface {p0, p1, p2}, Lte/e;->e(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;I)V

    return-void
.end method

.method public final f(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;)V
    .locals 1

    const-string v0, "taskIcon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/w;->q:Lte/c;

    invoke-interface {p0, p1}, Lte/c;->f(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;)V

    return-void
.end method

.method public final g(Landroidx/databinding/ViewStubProxy;Landroidx/lifecycle/LifecycleOwner;Lum/c;)V
    .locals 1

    const-string v0, "lifecycleOwner"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "inflatedSetter"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/w;->p:Lte/d;

    invoke-interface {p0, p1, p2, p3}, Lte/d;->g(Landroidx/databinding/ViewStubProxy;Landroidx/lifecycle/LifecycleOwner;Lum/c;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lse/w;->u:Ljava/lang/String;

    return-object p0
.end method

.method public final h(ILandroid/view/View;)V
    .locals 1

    const-string v0, "taskLock"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/w;->p:Lte/d;

    invoke-interface {p0, p1, p2}, Lte/d;->h(ILandroid/view/View;)V

    return-void
.end method

.method public final j(Ljava/util/List;Lum/e;)V
    .locals 0

    iget-object p0, p0, Lse/w;->r:Lte/e;

    invoke-interface {p0, p1, p2}, Lte/e;->j(Ljava/util/List;Lum/e;)V

    return-void
.end method

.method public final k(Lee/b;)V
    .locals 1

    const-string v0, "taskData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/w;->s:Lte/a;

    invoke-interface {p0, p1}, Lte/a;->k(Lee/b;)V

    return-void
.end method

.method public final l(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;Ljava/lang/CharSequence;La2/c;)V
    .locals 1

    const-string v0, "taskIcon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/w;->q:Lte/c;

    invoke-interface {p0, p1, p2, p3}, Lte/c;->l(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;Ljava/lang/CharSequence;La2/c;)V

    return-void
.end method

.method public final m(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;)V
    .locals 1

    const-string v0, "taskList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "splitBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/w;->q:Lte/c;

    invoke-interface {p0, p1, p2, p3}, Lte/c;->m(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;)V

    return-void
.end method

.method public final n(Landroid/view/View;)F
    .locals 0

    iget-object p0, p0, Lse/w;->t:Lte/b;

    invoke-interface {p0, p1}, Lte/b;->n(Landroid/view/View;)F

    move-result p0

    return p0
.end method

.method public final o(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;I)V
    .locals 1

    const-string v0, "taskIcon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/w;->q:Lte/c;

    invoke-interface {p0, p1, p2}, Lte/c;->o(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;I)V

    return-void
.end method

.method public final p(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V
    .locals 1

    const-string v0, "taskScene"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/w;->r:Lte/e;

    invoke-interface {p0, p1}, Lte/e;->p(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    return-void
.end method

.method public final q(F)V
    .locals 4

    iget-object v0, p0, Lse/r;->h:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getCircularListEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lse/r;->u()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getCircularListGap()I

    move-result v2

    int-to-float v2, v2

    sget-object v3, Lje/b;->j:Lje/a;

    invoke-virtual {v3, p1}, Lje/a;->getInterpolation(F)F

    move-result v3

    mul-float/2addr v3, v2

    float-to-int v2, v3

    invoke-virtual {v1}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v3

    if-ne v3, v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    :goto_1
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p1, v0

    iget-object p0, p0, Lse/w;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setColorFilter(F)V

    return-void
.end method

.method public final r(Lee/b;I)V
    .locals 7

    const-string p2, "itemData"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lse/w;->v:Lee/b;

    iget-object p2, p0, Lse/w;->m:Lde/s;

    invoke-virtual {p2, p1}, Lde/s;->c(Lee/b;)V

    iget-object v0, p0, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    iget-object v1, p1, Lee/b;->a:Ljava/util/List;

    iget-object v2, p1, Lee/b;->b:Lcom/honeyspace/ui/common/util/SplitBounds;

    iget-object v3, p0, Lse/r;->l:Loc/a;

    iget-object v4, p0, Lse/w;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-boolean v5, p1, Lee/b;->d:Z

    iget-object v6, p1, Lee/b;->e:Ljava/util/List;

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->b(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Loe/c;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;ZLjava/util/List;)V

    iget-object p2, p1, Lee/b;->a:Ljava/util/List;

    invoke-static {p2}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p2

    new-instance v0, Lcom/honeyspace/ui/common/util/SplitBounds;

    iget-object v1, p1, Lee/b;->b:Lcom/honeyspace/ui/common/util/SplitBounds;

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/util/SplitBounds;-><init>(Lcom/honeyspace/ui/common/util/SplitBounds;)V

    new-instance v1, Lse/t;

    invoke-direct {v1, p0, p1}, Lse/t;-><init>(Lse/w;Lee/b;)V

    iget-object v2, p0, Lse/w;->r:Lte/e;

    invoke-interface {v2, p2, v1}, Lte/e;->j(Ljava/util/List;Lum/e;)V

    new-instance v1, Lse/u;

    invoke-direct {v1, p0, p1}, Lse/u;-><init>(Lse/w;Lee/b;)V

    invoke-virtual {p0, p2, v0, v1}, Lse/w;->m(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;)V

    invoke-virtual {p0, p1}, Lse/w;->k(Lee/b;)V

    return-void
.end method

.method public final t()F
    .locals 2

    iget-object v0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v1, "itemView"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lse/w;->n(Landroid/view/View;)F

    move-result p0

    return p0
.end method

.method public final w()Z
    .locals 0

    iget-object p0, p0, Lse/w;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isThumbnailLoaded()Z

    move-result p0

    return p0
.end method

.method public final x()V
    .locals 2

    iget-object v0, p0, Lse/w;->v:Lee/b;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lee/b;->a:Ljava/util/List;

    invoke-static {v0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lse/v;

    invoke-direct {v1, p0}, Lse/v;-><init>(Lse/w;)V

    iget-object p0, p0, Lse/w;->r:Lte/e;

    invoke-interface {p0, v0, v1}, Lte/e;->j(Ljava/util/List;Lum/e;)V

    return-void

    :cond_0
    const-string p0, "taskData"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final y(IIIIILandroid/graphics/RectF;)V
    .locals 0

    const-string p2, "taskViewCoordinate"

    invoke-static {p6, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Lse/w;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    invoke-virtual {p0, p2, p1}, Lse/w;->o(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;I)V

    iget-object p1, p0, Lse/w;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0, p1, p5}, Lse/w;->b(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;I)V

    iget-object p0, p0, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {p0, p6}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setSizeLayoutParams(Landroid/graphics/RectF;)V

    return-void
.end method

.method public final z()V
    .locals 2

    iget-object v0, p0, Lse/w;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    invoke-virtual {p0, v0}, Lse/w;->f(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;)V

    iget-object v0, p0, Lse/w;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0, v0}, Lse/w;->p(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    const/high16 v0, 0x3f800000    # 1.0f

    iget-object p0, p0, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void
.end method
