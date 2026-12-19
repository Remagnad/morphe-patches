.class public final Lhc/a0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lhc/h0;

.field public final synthetic i:Landroid/view/View;

.field public final synthetic j:Lfc/i;


# direct methods
.method public constructor <init>(Lhc/h0;Landroid/view/View;Lfc/i;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhc/a0;->h:Lhc/h0;

    iput-object p2, p0, Lhc/a0;->i:Landroid/view/View;

    iput-object p3, p0, Lhc/a0;->j:Lfc/i;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lhc/a0;

    iget-object v0, p0, Lhc/a0;->i:Landroid/view/View;

    iget-object v1, p0, Lhc/a0;->j:Lfc/i;

    iget-object p0, p0, Lhc/a0;->h:Lhc/h0;

    invoke-direct {p1, p0, v0, v1, p2}, Lhc/a0;-><init>(Lhc/h0;Landroid/view/View;Lfc/i;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhc/a0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhc/a0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhc/a0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lhc/a0;->e:I

    iget-object v2, p0, Lhc/a0;->i:Landroid/view/View;

    iget-object v3, p0, Lhc/a0;->h:Lhc/h0;

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v4, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    move-object v1, v2

    check-cast v1, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v1}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v1

    iput v4, p0, Lhc/a0;->e:I

    invoke-virtual {p1, v1, p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->H(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    check-cast p1, Lfc/i;

    if-eqz p1, :cond_3

    iget-object v0, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    iget-object p0, p0, Lhc/a0;->j:Lfc/i;

    invoke-virtual {p0}, Lfc/i;->c()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {p0}, Lfc/i;->c()I

    move-result p0

    iget-object p1, v3, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {p1, v2, p0}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;I)V

    iget-object p0, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X()V

    :cond_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
