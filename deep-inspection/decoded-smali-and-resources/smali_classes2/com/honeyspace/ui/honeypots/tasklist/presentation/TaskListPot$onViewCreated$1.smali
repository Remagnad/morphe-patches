.class public final Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListPot$onViewCreated$1;
.super Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lie/q1;


# direct methods
.method public constructor <init>(Lie/q1;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListPot$onViewCreated$1;->e:Lie/q1;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPause(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListPot$onViewCreated$1;->e:Lie/q1;

    const-string p1, "onPause() called"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final onResume(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "onResume() called"

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListPot$onViewCreated$1;->e:Lie/q1;

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lie/q1;->e()Lie/u;

    move-result-object p1

    invoke-virtual {p1}, Lie/u;->b()I

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->o()V

    :cond_0
    return-void
.end method

.method public final onStop(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 4

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "onStop() called"

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListPot$onViewCreated$1;->e:Lie/q1;

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lie/q1;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    iget-object v1, p1, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->l:Landroid/view/View;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "resetView"

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p1, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->l:Landroid/view/View;

    const-string v2, "animateView"

    if-eqz v1, :cond_3

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setTranslationY(F)V

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->l:Landroid/view/View;

    if-eqz p1, :cond_2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->setScale(Landroid/view/View;F)V

    :goto_0
    iget-object p1, p0, Lie/q1;->B:Lie/f;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lie/f;->g()V

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->y()V

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->k()V

    return-void

    :cond_1
    const-string p0, "recentsView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_4
    const-string p0, "containerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method
