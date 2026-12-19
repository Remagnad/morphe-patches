.class public final Lof/o3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lof/b5;


# direct methods
.method public constructor <init>(Lof/b5;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lof/o3;->h:Lof/b5;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lof/o3;

    iget-object p0, p0, Lof/o3;->h:Lof/b5;

    invoke-direct {v0, p0, p2}, Lof/o3;-><init>(Lof/b5;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lof/o3;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lof/o3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/o3;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/o3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lof/o3;->e:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "workspace grid changed by homeup : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lof/o3;->h:Lof/b5;

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->getGrid()Landroid/graphics/Point;

    move-result-object v0

    invoke-virtual {p0}, Lof/b5;->k()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "workspaceFastRecyclerView"

    if-eqz v0, :cond_1

    iget-object p0, p0, Lof/b5;->H:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    if-eqz p0, :cond_0

    sget p1, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->r:I

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->s(Z)V

    goto :goto_0

    :cond_0
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-virtual {p0}, Lof/b5;->k()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->M0()V

    invoke-virtual {p0}, Lof/b5;->k()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->getGrid()Landroid/graphics/Point;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "newLayoutStyle"

    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Lpf/e0;

    invoke-direct {v4, v2, v0, p1}, Lpf/e0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i1:Lum/a;

    iget-object p1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f1:Landroidx/databinding/ObservableInt;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/databinding/ObservableInt;->set(I)V

    invoke-virtual {p0}, Lof/b5;->k()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i1:Lum/a;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_2
    invoke-virtual {p0}, Lof/b5;->k()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->H0()V

    iget-object p0, p0, Lof/b5;->H:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateSyncOnGuideAfterPagedAdded()V

    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
