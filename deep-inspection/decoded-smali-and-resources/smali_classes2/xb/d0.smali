.class public final Lxb/d0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lxb/m0;


# direct methods
.method public constructor <init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxb/d0;->e:Lxb/m0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lxb/d0;

    iget-object p0, p0, Lxb/d0;->e:Lxb/m0;

    invoke-direct {p1, p0, p2}, Lxb/d0;-><init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxb/d0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxb/d0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxb/d0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lxb/d0;->e:Lxb/m0;

    invoke-virtual {p0}, Lxb/m0;->c()Lac/i;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/MultiSelectPanel;->runPendingUninstall()V

    iget-object p1, p0, Lxb/m0;->B:Lvb/a;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lvb/a;->k()V

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setHasChangedToNormalWhileHomeIsNotShown(Z)V

    invoke-virtual {p0}, Lxb/m0;->f()Lcom/honeyspace/ui/common/SPayHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/SPayHandler;->setPaused(Z)V

    iget-object v0, p0, Lxb/m0;->e:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "GetWorkspaceLayoutParameter"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    if-eqz v0, :cond_1

    const-string v1, "IsDiscoverPageTotallyShown"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    move p1, v1

    :cond_1
    if-nez p1, :cond_2

    invoke-virtual {p0}, Lxb/m0;->f()Lcom/honeyspace/ui/common/SPayHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/SPayHandler;->updateSpayHandler()V

    :cond_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
