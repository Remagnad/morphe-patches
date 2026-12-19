.class public final Lpf/x;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/sdk/source/entity/PendingItem;

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public final synthetic i:Llf/i0;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/PendingItem;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lpf/x;->e:Lcom/honeyspace/sdk/source/entity/PendingItem;

    iput-object p2, p0, Lpf/x;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object p3, p0, Lpf/x;->i:Llf/i0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lpf/x;

    iget-object v0, p0, Lpf/x;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v1, p0, Lpf/x;->i:Llf/i0;

    iget-object p0, p0, Lpf/x;->e:Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-direct {p1, p0, v0, v1, p2}, Lpf/x;-><init>(Lcom/honeyspace/sdk/source/entity/PendingItem;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/i0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lpf/x;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lpf/x;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lpf/x;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lpf/x;->e:Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetId()I

    move-result v0

    const/4 v1, -0x1

    iget-object v3, p0, Lpf/x;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetId()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->y(Landroid/content/ComponentName;Landroid/os/UserHandle;)I

    move-result v0

    :goto_0
    move v6, v0

    new-instance v0, Llf/h0;

    iget-object v1, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v1, Ljf/q;

    invoke-virtual {v1}, Ljf/q;->q()I

    move-result v5

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v7

    const-string v1, "pendingItem.componentName.flattenToShortString()"

    invoke-static {v7, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanX()I

    move-result v8

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanY()I

    move-result v9

    iget-object p0, p0, Lpf/x;->i:Llf/i0;

    invoke-virtual {p0}, Llf/i0;->c()I

    move-result v10

    invoke-virtual {p0}, Llf/i0;->d()I

    move-result v11

    invoke-virtual {p0}, Llf/i0;->e()I

    move-result v12

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getUser()Landroid/os/UserHandle;

    move-result-object v13

    move-object v4, v0

    invoke-direct/range {v4 .. v13}, Llf/h0;-><init>(IILjava/lang/String;IIIIILandroid/os/UserHandle;)V

    iget-object p1, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast p1, Ljf/q;

    invoke-virtual {p1, v0}, Ljf/q;->v(Llf/i0;)V

    invoke-virtual {p0}, Llf/i0;->c()I

    move-result v4

    invoke-virtual {p0}, Llf/i0;->d()I

    move-result v5

    invoke-virtual {p0}, Llf/i0;->e()I

    move-result v6

    invoke-static {v3}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    const/4 p1, 0x0

    const/4 v9, 0x0

    new-instance v10, Lpf/a0;

    const/4 v8, 0x0

    move-object v2, v10

    move-object v7, v0

    invoke-direct/range {v2 .. v8}, Lpf/a0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;IIILcom/honeyspace/sdk/source/entity/WidgetItem;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    move-object v7, p0

    move-object v8, p1

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
