.class public final Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspacePot$onViewCreated$1;
.super Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lof/b5;


# direct methods
.method public constructor <init>(Lof/b5;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspacePot$onViewCreated$1;->e:Lof/b5;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPause(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 2

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspacePot$onViewCreated$1;->e:Lof/b5;

    iget-object p1, p0, Lof/b5;->l:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p1, v1, v0, v1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->clearResizeFrameIfExists$default(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Ljava/lang/String;ILjava/lang/Object;)V

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lof/b5;->d(Lof/b5;Z)V

    return-void
.end method

.method public final onResume(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 5

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspacePot$onViewCreated$1;->e:Lof/b5;

    iget-object p1, p0, Lof/b5;->K:Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;->setRunnable(Ljava/lang/Runnable;)V

    :goto_0
    iput-object v0, p0, Lof/b5;->K:Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;

    iget-object p1, p0, Lof/b5;->w:Lcom/honeyspace/sdk/HoneySystemController;

    sget-object v1, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->GESTURE:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-interface {p1, v1}, Lcom/honeyspace/sdk/HoneySystemController;->isRunning(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_2

    new-instance p1, Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;

    new-instance v2, Lof/o2;

    invoke-direct {v2, p0, v1}, Lof/o2;-><init>(Lof/b5;I)V

    const-string v3, "startWidgetListening"

    invoke-direct {p1, v2, v1, v3}, Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;-><init>(Ljava/lang/Runnable;ZLjava/lang/String;)V

    iget-object v2, p0, Lof/b5;->deJankUtils:Lcom/honeyspace/common/performance/DeJankUtils;

    if-eqz v2, :cond_1

    invoke-virtual {v2, p1}, Lcom/honeyspace/common/performance/DeJankUtils;->postAfterTraversal(Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;)V

    iput-object p1, p0, Lof/b5;->K:Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;

    goto :goto_1

    :cond_1
    const-string p0, "deJankUtils"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object p1, p0, Lof/b5;->G:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->startListening()V

    :goto_1
    invoke-static {p0, v1}, Lof/b5;->d(Lof/b5;Z)V

    invoke-virtual {p0}, Lof/b5;->l()Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, p0, Lof/b5;->F:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p1}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSpaceSharedViewModel;

    iget v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSpaceSharedViewModel;->h:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->orientation:I

    if-eq v1, v3, :cond_5

    const-string v1, "Update layout as preview orientation remains"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lof/b5;->k()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    iget-object v3, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    if-eqz v3, :cond_3

    iget-object v4, v3, Llf/s;->m:Llf/r;

    invoke-virtual {v4}, Llf/r;->R()Landroid/graphics/Point;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->K0(Landroid/graphics/Point;)V

    iget-object v3, v3, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->J0(Lcom/honeyspace/sdk/source/entity/IconStyle;)V

    :cond_3
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u0()V

    iget-object v1, p0, Lof/b5;->H:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P()I

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->v(IZ)V

    goto :goto_2

    :cond_4
    const-string p0, "workspaceFastRecyclerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5
    :goto_2
    invoke-interface {p1}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSpaceSharedViewModel;

    iput v2, p1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSpaceSharedViewModel;->h:I

    :cond_6
    iget-object p1, p0, Lof/b5;->I:Lcom/honeyspace/sdk/HoneyState;

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Lof/b5;->m()V

    :cond_7
    return-void
.end method

.method public final onStop(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspacePot$onViewCreated$1;->e:Lof/b5;

    iget-object p1, p0, Lof/b5;->K:Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;->setRunnable(Ljava/lang/Runnable;)V

    :goto_0
    iput-object v0, p0, Lof/b5;->K:Lcom/honeyspace/common/performance/DeJankUtils$DeJankRunnable;

    iget-object p0, p0, Lof/b5;->G:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->stopListening()V

    return-void
.end method
