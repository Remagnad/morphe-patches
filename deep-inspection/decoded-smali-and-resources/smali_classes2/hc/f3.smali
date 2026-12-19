.class public final Lhc/f3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lhc/k3;


# direct methods
.method public constructor <init>(Lhc/k3;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhc/f3;->e:Lhc/k3;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lhc/f3;

    iget-object p0, p0, Lhc/f3;->e:Lhc/k3;

    invoke-direct {p1, p0, p2}, Lhc/f3;-><init>(Lhc/k3;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lmm/n;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhc/f3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhc/f3;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhc/f3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lhc/f3;->e:Lhc/k3;

    invoke-virtual {p0}, Lhc/k3;->d()Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/common/data/PanelState;->CLOSE:Lcom/honeyspace/common/data/PanelState;

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->f(Lcom/honeyspace/common/data/PanelState;)V

    invoke-virtual {p0}, Lhc/k3;->d()Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->q:Lcc/c;

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lcc/c;->a(Landroid/view/View;J)Lkotlinx/coroutines/Job;

    iget-object p0, p0, Lhc/k3;->l:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-interface {p0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->closeDockedTaskBarQuickOption()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
