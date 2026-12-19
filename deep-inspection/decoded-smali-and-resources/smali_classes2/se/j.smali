.class public Lse/j;
.super Lse/r;
.source "SourceFile"

# interfaces
.implements Lte/d;
.implements Lte/c;
.implements Lte/e;
.implements Lte/a;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

.field public B:Landroid/widget/TextView;

.field public C:Landroid/view/View;

.field public final D:Lse/c;

.field public final E:Lse/c;

.field public final F:Loj/i;

.field public final m:Lde/i;

.field public final n:Landroidx/lifecycle/LifecycleOwner;

.field public final o:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

.field public final p:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public final q:Lum/e;

.field public final synthetic r:Lte/d;

.field public final synthetic s:Lte/c;

.field public final synthetic t:Lte/e;

.field public final synthetic u:Lte/a;

.field public final v:Ljava/lang/String;

.field public w:Lee/b;

.field public final x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

.field public final y:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

.field public final z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;


# direct methods
.method public constructor <init>(Lde/i;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILqh/a;Lie/r0;Lie/r0;Lie/r0;Lie/s0;)V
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

    invoke-direct {p0, p1}, Lse/r;-><init>(Landroidx/databinding/ViewDataBinding;)V

    iput-object p1, p0, Lse/j;->m:Lde/i;

    iput-object p2, p0, Lse/j;->n:Landroidx/lifecycle/LifecycleOwner;

    iput-object p3, p0, Lse/j;->o:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iput-object p4, p0, Lse/j;->p:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput-object p10, p0, Lse/j;->q:Lum/e;

    iput-object p6, p0, Lse/j;->r:Lte/d;

    iput-object p7, p0, Lse/j;->s:Lte/c;

    iput-object p8, p0, Lse/j;->t:Lte/e;

    iput-object p9, p0, Lse/j;->u:Lte/a;

    const-string p6, "ListTaskViewHolder"

    iput-object p6, p0, Lse/j;->v:Ljava/lang/String;

    iget-object p6, p1, Lde/i;->k:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const-string p7, "binding.taskView"

    invoke-static {p6, p7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p6, p0, Lse/j;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    iget-object p6, p1, Lde/i;->h:Landroid/view/View;

    const-string p7, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskIconView"

    invoke-static {p6, p7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p6, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    iput-object p6, p0, Lse/j;->y:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    iget-object p6, p1, Lde/i;->j:Landroid/view/View;

    const-string p7, "null cannot be cast to non-null type com.honeyspace.ui.common.taskScene.TaskSceneView"

    invoke-static {p6, p7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p6, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    iput-object p6, p0, Lse/j;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    iget-object p6, p1, Lde/i;->e:Lde/c;

    iget-object p6, p6, Lde/c;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    const-string p7, "binding.digitalWellBeing.banner"

    invoke-static {p6, p7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p6, p0, Lse/j;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    new-instance p7, Lse/c;

    const/4 p8, 0x0

    invoke-direct {p7, p0, p8}, Lse/c;-><init>(Lse/j;I)V

    iput-object p7, p0, Lse/j;->D:Lse/c;

    new-instance p7, Lse/c;

    const/4 p8, 0x1

    invoke-direct {p7, p0, p8}, Lse/c;-><init>(Lse/j;I)V

    iput-object p7, p0, Lse/j;->E:Lse/c;

    new-instance p7, Loj/i;

    invoke-direct {p7, p0, p8}, Loj/i;-><init>(Lcom/honeyspace/common/log/LogTag;I)V

    iput-object p7, p0, Lse/j;->F:Loj/i;

    invoke-virtual {p1, p2}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p1, p4}, Lde/i;->d(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V

    invoke-virtual {p1, p3}, Lde/i;->e(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;)V

    invoke-virtual {p0, p6, p5}, Lse/j;->c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;I)V

    iget-object p1, p1, Lde/i;->i:Landroidx/databinding/ViewStubProxy;

    const-string p3, "binding.taskLockStub"

    invoke-static {p1, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p3, Ljc/q1;

    const/4 p4, 0x5

    invoke-direct {p3, p4, p0}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, p1, p2, p3}, Lse/j;->g(Landroidx/databinding/ViewStubProxy;Landroidx/lifecycle/LifecycleOwner;Lum/c;)V

    return-void
.end method


# virtual methods
.method public A(F)V
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p1, v0, p1

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lk9/c;->j(FFF)F

    move-result p1

    iget-object v0, p0, Lse/j;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0}, Lse/j;->D()Lee/b;

    move-result-object p0

    iget-object p0, p0, Lee/b;->f:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/time/Duration;

    if-eqz p0, :cond_0

    invoke-static {v0, p0}, Lhi/a;->f1(Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;Ljava/time/Duration;)V

    :cond_0
    return-void
.end method

.method public B(F)V
    .locals 2

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isBarModel()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lse/j;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setColorFilter(F)V

    :cond_0
    return-void
.end method

.method public C(F)V
    .locals 2

    invoke-virtual {p0}, Lse/r;->s()Lre/a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v1, p1}, Landroid/view/animation/LinearInterpolator;->getInterpolation(F)F

    move-result p1

    iget-object v0, v0, Lre/a;->a:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getCurveEffectScale()F

    move-result v0

    mul-float/2addr v0, p1

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float v0, p1, v0

    const v1, 0x3f5d70a4    # 0.865f

    invoke-static {v0, v1, p1}, Lk9/c;->j(FFF)F

    move-result p1

    iget-object p0, p0, Lse/j;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setScrollScale(F)V

    return-void
.end method

.method public final D()Lee/b;
    .locals 0

    iget-object p0, p0, Lse/j;->w:Lee/b;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "taskData"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public E()Landroidx/lifecycle/Observer;
    .locals 0

    iget-object p0, p0, Lse/j;->E:Lse/c;

    return-object p0
.end method

.method public F()Landroidx/lifecycle/Observer;
    .locals 0

    iget-object p0, p0, Lse/j;->D:Lse/c;

    return-object p0
.end method

.method public G()Loe/c;
    .locals 0

    iget-object p0, p0, Lse/j;->F:Loj/i;

    return-object p0
.end method

.method public H()V
    .locals 4

    iget-object v0, p0, Lse/j;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationZ(F)V

    invoke-static {v0, v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->setScale(Landroid/view/View;F)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setScrollScale(F)V

    new-instance v1, Lmm/f;

    invoke-direct {v1, v2, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setLaunchScale(Lmm/f;)V

    new-instance v1, Loc/a;

    invoke-direct {v1}, Loc/a;-><init>()V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setTaskViewDelegate(Loe/c;)V

    iget-object p0, p0, Lse/j;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setColorFilter(F)V

    return-void
.end method

.method public I()V
    .locals 3

    iget-object v0, p0, Lse/j;->C:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    instance-of v2, v0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_1

    move-object v1, v0

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    :cond_1
    if-eqz v1, :cond_3

    const v0, 0x800055

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const v0, 0x7f070ae5

    iget-object v2, p0, Lse/r;->i:Landroid/content/res/Resources;

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    iget-object p0, p0, Lse/j;->C:Landroid/view/View;

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public J()V
    .locals 2

    iget-object v0, p0, Lse/j;->p:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    iget-object v1, p0, Lse/j;->n:Landroidx/lifecycle/LifecycleOwner;

    invoke-virtual {p0}, Lse/j;->E()Landroidx/lifecycle/Observer;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method public K(Landroid/widget/TextView;)V
    .locals 1

    iget-object p1, p0, Lse/j;->p:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    iget-object v0, p0, Lse/j;->n:Landroidx/lifecycle/LifecycleOwner;

    invoke-virtual {p0}, Lse/j;->F()Landroidx/lifecycle/Observer;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method public final a(Landroidx/lifecycle/MutableLiveData;Ljava/lang/String;Ljava/lang/CharSequence;)V
    .locals 1

    const-string v0, "descriptionData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "format"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/j;->r:Lte/d;

    invoke-interface {p0, p1, p2, p3}, Lte/d;->a(Landroidx/lifecycle/MutableLiveData;Ljava/lang/String;Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final b(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;I)V
    .locals 1

    const-string v0, "taskScene"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/j;->t:Lte/e;

    invoke-interface {p0, p1, p2}, Lte/e;->b(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;I)V

    return-void
.end method

.method public final c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;I)V
    .locals 0

    iget-object p0, p0, Lse/j;->u:Lte/a;

    invoke-interface {p0, p1, p2}, Lte/a;->c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;I)V

    return-void
.end method

.method public final d(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;III)V
    .locals 1

    const-string v0, "taskIcon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/j;->s:Lte/c;

    invoke-interface {p0, p1, p2, p3, p4}, Lte/c;->d(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;III)V

    return-void
.end method

.method public final e(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;I)V
    .locals 1

    const-string v0, "taskScene"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/j;->t:Lte/e;

    invoke-interface {p0, p1, p2}, Lte/e;->e(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;I)V

    return-void
.end method

.method public final f(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;)V
    .locals 1

    const-string v0, "taskIcon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/j;->s:Lte/c;

    invoke-interface {p0, p1}, Lte/c;->f(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;)V

    return-void
.end method

.method public final g(Landroidx/databinding/ViewStubProxy;Landroidx/lifecycle/LifecycleOwner;Lum/c;)V
    .locals 1

    const-string v0, "lifecycleOwner"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "inflatedSetter"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/j;->r:Lte/d;

    invoke-interface {p0, p1, p2, p3}, Lte/d;->g(Landroidx/databinding/ViewStubProxy;Landroidx/lifecycle/LifecycleOwner;Lum/c;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lse/j;->v:Ljava/lang/String;

    return-object p0
.end method

.method public final h(ILandroid/view/View;)V
    .locals 1

    const-string v0, "taskLock"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/j;->r:Lte/d;

    invoke-interface {p0, p1, p2}, Lte/d;->h(ILandroid/view/View;)V

    return-void
.end method

.method public final j(Ljava/util/List;Lum/e;)V
    .locals 0

    iget-object p0, p0, Lse/j;->t:Lte/e;

    invoke-interface {p0, p1, p2}, Lte/e;->j(Ljava/util/List;Lum/e;)V

    return-void
.end method

.method public final k(Lee/b;)V
    .locals 1

    const-string v0, "taskData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/j;->u:Lte/a;

    invoke-interface {p0, p1}, Lte/a;->k(Lee/b;)V

    return-void
.end method

.method public final l(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;Ljava/lang/CharSequence;La2/c;)V
    .locals 1

    const-string v0, "taskIcon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/j;->s:Lte/c;

    invoke-interface {p0, p1, p2, p3}, Lte/c;->l(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;Ljava/lang/CharSequence;La2/c;)V

    return-void
.end method

.method public final m(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;)V
    .locals 1

    const-string v0, "taskList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "splitBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/j;->s:Lte/c;

    invoke-interface {p0, p1, p2, p3}, Lte/c;->m(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;)V

    return-void
.end method

.method public final o(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;I)V
    .locals 1

    const-string v0, "taskIcon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/j;->s:Lte/c;

    invoke-interface {p0, p1, p2}, Lte/c;->o(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;I)V

    return-void
.end method

.method public final p(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V
    .locals 1

    const-string v0, "taskScene"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lse/j;->t:Lte/e;

    invoke-interface {p0, p1}, Lte/e;->p(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    return-void
.end method

.method public q(F)V
    .locals 0

    invoke-virtual {p0, p1}, Lse/j;->C(F)V

    invoke-virtual {p0, p1}, Lse/j;->B(F)V

    invoke-virtual {p0, p1}, Lse/j;->A(F)V

    return-void
.end method

.method public final r(Lee/b;I)V
    .locals 12

    const-string v0, "itemData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lse/j;->p:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->o0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Lse/j;->m:Lde/i;

    const/4 v2, 0x0

    const-string v3, "binding.root"

    if-eqz v0, :cond_1

    iget-object v0, p0, Lse/j;->B:Landroid/widget/TextView;

    if-nez v0, :cond_0

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v4, 0x7f0d0226

    invoke-virtual {v0, v4, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lse/j;->B:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-static {v2, v0, v3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lse/r;->u()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getIconSize()I

    move-result v2

    invoke-virtual {p0}, Lse/r;->u()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getIconStarMargin()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    iput v2, v4, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    add-int/2addr v2, v3

    invoke-virtual {v4, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    iget-object v0, p0, Lse/j;->B:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    invoke-virtual {p0, v0}, Lse/j;->K(Landroid/widget/TextView;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lse/j;->B:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v4

    invoke-static {v4, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeView(Landroid/view/View;Landroid/view/View;)V

    iput-object v2, p0, Lse/j;->B:Landroid/widget/TextView;

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lse/j;->J()V

    iput-object p1, p0, Lse/j;->w:Lee/b;

    invoke-virtual {v1, p1}, Lde/i;->c(Lee/b;)V

    iget-object v5, p0, Lse/j;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    iget-object v6, p1, Lee/b;->a:Ljava/util/List;

    iget-object v7, p1, Lee/b;->b:Lcom/honeyspace/ui/common/util/SplitBounds;

    invoke-virtual {p0}, Lse/j;->G()Loe/c;

    move-result-object v8

    iget-object v9, p0, Lse/j;->o:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-boolean v10, p1, Lee/b;->d:Z

    iget-object v11, p1, Lee/b;->e:Ljava/util/List;

    invoke-virtual/range {v5 .. v11}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->b(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Loe/c;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;ZLjava/util/List;)V

    iget-object v0, p1, Lee/b;->a:Ljava/util/List;

    invoke-static {v0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/ui/common/util/SplitBounds;

    iget-object v2, p1, Lee/b;->b:Lcom/honeyspace/ui/common/util/SplitBounds;

    invoke-direct {v1, v2}, Lcom/honeyspace/ui/common/util/SplitBounds;-><init>(Lcom/honeyspace/ui/common/util/SplitBounds;)V

    new-instance v2, Lse/e;

    invoke-direct {v2, p0, p1, p2}, Lse/e;-><init>(Lse/j;Lee/b;I)V

    iget-object v3, p0, Lse/j;->t:Lte/e;

    invoke-interface {v3, v0, v2}, Lte/e;->j(Ljava/util/List;Lum/e;)V

    new-instance v2, Lse/h;

    invoke-direct {v2, p0, p1, p1, p2}, Lse/h;-><init>(Lse/j;Lee/b;Lee/b;I)V

    invoke-virtual {p0, v0, v1, v2}, Lse/j;->m(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;)V

    invoke-virtual {p0, p1}, Lse/j;->k(Lee/b;)V

    return-void
.end method

.method public final w()Z
    .locals 0

    iget-object p0, p0, Lse/j;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isThumbnailLoaded()Z

    move-result p0

    return p0
.end method

.method public final x()V
    .locals 2

    invoke-virtual {p0}, Lse/j;->D()Lee/b;

    move-result-object v0

    iget-object v0, v0, Lee/b;->a:Ljava/util/List;

    invoke-static {v0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lse/i;

    invoke-direct {v1, p0}, Lse/i;-><init>(Lse/j;)V

    iget-object p0, p0, Lse/j;->t:Lte/e;

    invoke-interface {p0, v0, v1}, Lte/e;->j(Ljava/util/List;Lum/e;)V

    return-void
.end method

.method public y(IIIIILandroid/graphics/RectF;)V
    .locals 0

    const-string p5, "taskViewCoordinate"

    invoke-static {p6, p5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p5, p0, Lse/j;->y:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    invoke-virtual {p0, p5, p1, p2, p3}, Lse/j;->d(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;III)V

    iget-object p1, p0, Lse/j;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0, p1, p4}, Lse/j;->e(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;I)V

    invoke-virtual {p0}, Lse/j;->I()V

    return-void
.end method

.method public final z()V
    .locals 3

    iget-object v0, p0, Lse/j;->y:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    invoke-virtual {p0, v0}, Lse/j;->f(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;)V

    iget-object v0, p0, Lse/j;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0, v0}, Lse/j;->p(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    invoke-virtual {p0}, Lse/j;->H()V

    iget-object v0, p0, Lse/j;->p:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Lse/j;->F()Landroidx/lifecycle/Observer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/lifecycle/LiveData;->removeObserver(Landroidx/lifecycle/Observer;)V

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Lse/j;->E()Landroidx/lifecycle/Observer;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/lifecycle/LiveData;->removeObserver(Landroidx/lifecycle/Observer;)V

    return-void
.end method
