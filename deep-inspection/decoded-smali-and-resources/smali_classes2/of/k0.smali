.class public final Lof/k0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/honeyspace/ui/common/iconview/IconView;

.field public final synthetic j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lof/k0;->i:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p2, p0, Lof/k0;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lof/k0;

    iget-object v1, p0, Lof/k0;->i:Lcom/honeyspace/ui/common/iconview/IconView;

    iget-object p0, p0, Lof/k0;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-direct {v0, v1, p0, p2}, Lof/k0;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lof/k0;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lof/k0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/k0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/k0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lof/k0;->e:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    iget-object v3, p0, Lof/k0;->i:Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v4, :cond_0

    iget-object v0, p0, Lof/k0;->h:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lof/k0;->h:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object v1

    const-string v5, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier"

    invoke-static {v1, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->getLocked()Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v2

    :cond_2
    iput-object p1, p0, Lof/k0;->h:Ljava/lang/Object;

    iput v4, p0, Lof/k0;->e:I

    const-wide/16 v4, 0x320

    invoke-static {v4, v5, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_3

    return-object v0

    :cond_3
    move-object v0, p1

    :goto_0
    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p0, p0, Lof/k0;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    const-string p1, "openFolderJob launched"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/view/View;->performClick()Z

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->h(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p1

    instance-of p1, p1, Lcom/honeyspace/sdk/PopupFolderMode;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->x:Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->q(Lcom/honeyspace/ui/common/iconview/IconView;Z)V

    iput v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    :cond_4
    return-object v2
.end method
