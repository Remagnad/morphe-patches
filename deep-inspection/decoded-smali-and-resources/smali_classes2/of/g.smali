.class public final Lof/g;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lof/g;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    iput-object p2, p0, Lof/g;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lof/g;

    iget-object v1, p0, Lof/g;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    iget-object p0, p0, Lof/g;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    invoke-direct {v0, v1, p0, p2}, Lof/g;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    iput p0, v0, Lof/g;->e:I

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lof/g;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/g;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p1, p0, Lof/g;->e:I

    iget-object v0, p0, Lof/g;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    invoke-static {v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->f(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    const/4 v2, -0x1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a0()Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isStartedPageReordering()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a0()Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getFromRank()I

    move-result v3

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    invoke-static {v1, v3}, Lt5/f;->r(Lmf/b;I)I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iput v1, v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->n:I

    if-ne v1, v2, :cond_1

    iget-object p0, p0, Lof/g;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->h:Lmf/b;

    check-cast p0, Ljf/q;

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Ljf/q;->s(IZ)I

    move-result p0

    iput p0, v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->n:I

    :cond_1
    const/4 p0, 0x2

    invoke-static {v0, p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->h(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;I)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
