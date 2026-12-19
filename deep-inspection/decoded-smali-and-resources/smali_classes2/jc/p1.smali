.class public final Ljc/p1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

.field public final synthetic i:Landroid/view/View;

.field public final synthetic j:Lcom/honeyspace/ui/common/entity/HoneyPot;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljc/p1;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iput-object p2, p0, Ljc/p1;->i:Landroid/view/View;

    iput-object p3, p0, Ljc/p1;->j:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Ljc/p1;

    iget-object v0, p0, Ljc/p1;->i:Landroid/view/View;

    iget-object v1, p0, Ljc/p1;->j:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-object p0, p0, Ljc/p1;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    invoke-direct {p1, p0, v0, v1, p2}, Ljc/p1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljc/p1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljc/p1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljc/p1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ljc/p1;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Ljc/p1;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->k:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "UpdatePanelWindow"

    invoke-static {p1, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    if-eqz p1, :cond_2

    new-instance v1, Lcom/honeyspace/common/data/PanelStateInfo;

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->MORETASKS:Lcom/honeyspace/sdk/HoneyType;

    sget-object v4, Lcom/honeyspace/common/data/PanelState;->TOGGLE:Lcom/honeyspace/common/data/PanelState;

    iget-object v5, p0, Ljc/p1;->j:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-object v6, p0, Ljc/p1;->i:Landroid/view/View;

    invoke-direct {v1, v3, v6, v4, v5}, Lcom/honeyspace/common/data/PanelStateInfo;-><init>(Lcom/honeyspace/sdk/HoneyType;Landroid/view/View;Lcom/honeyspace/common/data/PanelState;Ljava/lang/Object;)V

    iput v2, p0, Ljc/p1;->e:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
