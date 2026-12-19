.class public final Lse/n;
.super Lse/r;
.source "SourceFile"

# interfaces
.implements Lte/d;
.implements Lte/c;
.implements Lte/a;
.implements Lte/b;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final m:Lde/g;

.field public final n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

.field public final o:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public final synthetic p:Lte/d;

.field public final synthetic q:Lte/c;

.field public final synthetic r:Lte/a;

.field public final synthetic s:Lte/b;

.field public final t:Ljava/lang/String;

.field public u:Lee/b;

.field public final v:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

.field public final w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

.field public final x:Lcom/honeyspace/ui/common/taskScene/SlimTaskSceneView;

.field public final y:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lde/g;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILqh/a;Lie/r0;Lie/r0;Lqh/a;)V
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

    const-string v0, "digitalWellBeingDelegator"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scrollProgressDelegator"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lse/r;-><init>(Landroidx/databinding/ViewDataBinding;)V

    iput-object p1, p0, Lse/n;->m:Lde/g;

    iput-object p3, p0, Lse/n;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iput-object p4, p0, Lse/n;->o:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput-object p6, p0, Lse/n;->p:Lte/d;

    iput-object p7, p0, Lse/n;->q:Lte/c;

    iput-object p8, p0, Lse/n;->r:Lte/a;

    iput-object p9, p0, Lse/n;->s:Lte/b;

    const-string p6, "SlimListTaskViewHolder"

    iput-object p6, p0, Lse/n;->t:Ljava/lang/String;

    iget-object p6, p1, Lde/g;->l:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const-string p7, "binding.taskView"

    invoke-static {p6, p7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p6, p0, Lse/n;->v:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    iget-object p6, p1, Lde/g;->h:Landroid/view/View;

    const-string p7, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskIconView"

    invoke-static {p6, p7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p6, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    iput-object p6, p0, Lse/n;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    iget-object p7, p1, Lde/g;->k:Lcom/honeyspace/ui/common/taskScene/SlimTaskSceneView;

    const-string p8, "null cannot be cast to non-null type com.honeyspace.ui.common.taskScene.TaskSceneView"

    invoke-static {p7, p8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p7, p0, Lse/n;->x:Lcom/honeyspace/ui/common/taskScene/SlimTaskSceneView;

    iget-object p7, p1, Lde/g;->i:Landroid/widget/TextView;

    const-string p8, "binding.label"

    invoke-static {p7, p8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p7, p0, Lse/n;->y:Landroid/widget/TextView;

    iget-object p7, p1, Lde/g;->e:Lde/c;

    iget-object p7, p7, Lde/c;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    const-string p8, "binding.digitalWellBeing.banner"

    invoke-static {p7, p8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p1, p4}, Lde/g;->d(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V

    invoke-virtual {p1, p3}, Lde/g;->e(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;)V

    iget-object p1, p1, Lde/g;->j:Landroidx/databinding/ViewStubProxy;

    const-string p3, "binding.taskLockStub"

    invoke-static {p1, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p3, Lse/k;

    invoke-direct {p3, p0}, Lse/k;-><init>(Lse/n;)V

    invoke-virtual {p0, p1, p2, p3}, Lse/n;->g(Landroidx/databinding/ViewStubProxy;Landroidx/lifecycle/LifecycleOwner;Lum/c;)V

    int-to-float p1, p5

    const/high16 p2, 0x40200000    # 2.5f

    div-float/2addr p1, p2

    float-to-int p1, p1

    invoke-virtual {p0, p7, p1}, Lse/n;->c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;I)V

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

    iget-object p0, p0, Lse/n;->p:Lte/d;

    invoke-interface {p0, p1, p2, p3}, Lte/d;->a(Landroidx/lifecycle/MutableLiveData;Ljava/lang/String;Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;I)V
    .locals 0

    iget-object p0, p0, Lse/n;->r:Lte/a;

    invoke-interface {p0, p1, p2}, Lte/a;->c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;I)V

    return-void
.end method

.method public final d(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;III)V
    .locals 1

    const-string v0, "taskIcon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/n;->q:Lte/c;

    invoke-interface {p0, p1, p2, p3, p4}, Lte/c;->d(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;III)V

    return-void
.end method

.method public final f(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;)V
    .locals 1

    const-string v0, "taskIcon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/n;->q:Lte/c;

    invoke-interface {p0, p1}, Lte/c;->f(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;)V

    return-void
.end method

.method public final g(Landroidx/databinding/ViewStubProxy;Landroidx/lifecycle/LifecycleOwner;Lum/c;)V
    .locals 1

    const-string v0, "lifecycleOwner"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "inflatedSetter"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/n;->p:Lte/d;

    invoke-interface {p0, p1, p2, p3}, Lte/d;->g(Landroidx/databinding/ViewStubProxy;Landroidx/lifecycle/LifecycleOwner;Lum/c;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lse/n;->t:Ljava/lang/String;

    return-object p0
.end method

.method public final h(ILandroid/view/View;)V
    .locals 1

    const-string v0, "taskLock"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/n;->p:Lte/d;

    invoke-interface {p0, p1, p2}, Lte/d;->h(ILandroid/view/View;)V

    return-void
.end method

.method public final k(Lee/b;)V
    .locals 1

    const-string v0, "taskData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/n;->r:Lte/a;

    invoke-interface {p0, p1}, Lte/a;->k(Lee/b;)V

    return-void
.end method

.method public final l(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;Ljava/lang/CharSequence;La2/c;)V
    .locals 1

    const-string v0, "taskIcon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/n;->q:Lte/c;

    invoke-interface {p0, p1, p2, p3}, Lte/c;->l(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;Ljava/lang/CharSequence;La2/c;)V

    return-void
.end method

.method public final m(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;)V
    .locals 1

    const-string v0, "taskList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "splitBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/n;->q:Lte/c;

    invoke-interface {p0, p1, p2, p3}, Lte/c;->m(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;)V

    return-void
.end method

.method public final n(Landroid/view/View;)F
    .locals 0

    iget-object p0, p0, Lse/n;->s:Lte/b;

    invoke-interface {p0, p1}, Lte/b;->n(Landroid/view/View;)F

    move-result p0

    return p0
.end method

.method public final o(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;I)V
    .locals 1

    const-string v0, "taskIcon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/n;->q:Lte/c;

    invoke-interface {p0, p1, p2}, Lte/c;->o(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;I)V

    return-void
.end method

.method public final q(F)V
    .locals 2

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

    if-eqz v0, :cond_0

    sget-object v0, Lje/b;->j:Lje/a;

    invoke-virtual {v0, p1}, Lje/a;->getInterpolation(F)F

    move-result v0

    const/high16 v1, 0x3e000000    # 0.125f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    iget-object v0, p0, Lse/n;->v:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setScrollScale(F)V

    :cond_0
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p1, v0

    iget-object p0, p0, Lse/n;->x:Lcom/honeyspace/ui/common/taskScene/SlimTaskSceneView;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setColorFilter(F)V

    return-void
.end method

.method public final r(Lee/b;I)V
    .locals 7

    const-string p2, "itemData"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lse/n;->u:Lee/b;

    iget-object p2, p0, Lse/n;->m:Lde/g;

    invoke-virtual {p2, p1}, Lde/g;->c(Lee/b;)V

    iget-object v0, p0, Lse/n;->v:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    iget-object v1, p1, Lee/b;->a:Ljava/util/List;

    iget-object v2, p1, Lee/b;->b:Lcom/honeyspace/ui/common/util/SplitBounds;

    iget-object v3, p0, Lse/r;->l:Loc/a;

    iget-object v4, p0, Lse/n;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-boolean v5, p1, Lee/b;->d:Z

    iget-object v6, p1, Lee/b;->e:Ljava/util/List;

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->b(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Loe/c;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;ZLjava/util/List;)V

    invoke-virtual {p0}, Lse/r;->u()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    new-instance p2, Ljava/util/ArrayList;

    iget-object v0, p1, Lee/b;->a:Ljava/util/List;

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/shared/recents/model/Task;

    new-instance v2, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;

    new-instance v3, Lcom/android/systemui/shared/recents/model/ThumbnailData;

    invoke-direct {v3}, Lcom/android/systemui/shared/recents/model/ThumbnailData;-><init>()V

    invoke-direct {v2, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;-><init>(Lcom/android/systemui/shared/recents/model/ThumbnailData;)V

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance v1, Lse/m;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lse/m;-><init>(Lse/n;I)V

    new-instance v2, Lse/m;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lse/m;-><init>(Lse/n;I)V

    iget-object v3, p0, Lse/n;->x:Lcom/honeyspace/ui/common/taskScene/SlimTaskSceneView;

    invoke-virtual {v3, p2, v1, v2}, Lcom/honeyspace/ui/common/taskScene/SlimTaskSceneView;->setSceneData(Ljava/util/List;Lum/a;Lum/a;)V

    iget-object p2, p1, Lee/b;->b:Lcom/honeyspace/ui/common/util/SplitBounds;

    const-string v1, "splitBounds"

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "lockData"

    iget-object v2, p1, Lee/b;->c:Lw8/h0;

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "isCoverLauncherTask"

    iget-object v2, p1, Lee/b;->e:Ljava/util/List;

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    sget-object v2, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    invoke-direct {v1, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v1, Lse/l;

    invoke-direct {v1, p0, p1}, Lse/l;-><init>(Lse/n;Lee/b;)V

    invoke-virtual {p0, v0, p2, v1}, Lse/n;->m(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;)V

    invoke-virtual {p0, p1}, Lse/n;->k(Lee/b;)V

    return-void
.end method

.method public final t()F
    .locals 2

    iget-object v0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v1, "itemView"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lse/n;->n(Landroid/view/View;)F

    move-result p0

    return p0
.end method

.method public final y(IIIIILandroid/graphics/RectF;)V
    .locals 0

    const-string p2, "taskViewCoordinate"

    invoke-static {p6, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Lse/n;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    invoke-virtual {p0, p2, p1}, Lse/n;->o(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;I)V

    iget-object p0, p0, Lse/n;->v:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {p0, p6}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setSizeLayoutParams(Landroid/graphics/RectF;)V

    return-void
.end method

.method public final z()V
    .locals 3

    iget-object v0, p0, Lse/n;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    invoke-virtual {p0, v0}, Lse/n;->f(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;)V

    iget-object v0, p0, Lse/n;->v:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setScrollScale(F)V

    iget-object p0, p0, Lse/n;->x:Lcom/honeyspace/ui/common/taskScene/SlimTaskSceneView;

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setColorFilter(F)V

    return-void
.end method
