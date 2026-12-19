.class public final Lof/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lof/f;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    iput-object p2, p0, Lof/f;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lof/f;

    iget-object v1, p0, Lof/f;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    iget-object p0, p0, Lof/f;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-direct {v0, v1, p0, p2}, Lof/f;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    iput p0, v0, Lof/f;->e:I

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

    invoke-virtual {p0, p1, p2}, Lof/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p1, p0, Lof/f;->e:I

    iget-object v0, p0, Lof/f;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result p1

    iget-object p0, p0, Lof/f;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    iput p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->n:I

    const/4 p1, 0x3

    invoke-static {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->h(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;I)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
