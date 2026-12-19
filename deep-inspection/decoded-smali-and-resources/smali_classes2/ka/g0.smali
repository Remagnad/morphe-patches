.class public final Lka/g0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Z

.field public final synthetic h:Lka/y1;

.field public final synthetic i:Lga/c;


# direct methods
.method public constructor <init>(Lga/c;Lka/y1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p2, p0, Lka/g0;->h:Lka/y1;

    iput-object p1, p0, Lka/g0;->i:Lga/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lka/g0;

    iget-object v1, p0, Lka/g0;->h:Lka/y1;

    iget-object p0, p0, Lka/g0;->i:Lga/c;

    invoke-direct {v0, p0, v1, p2}, Lka/g0;-><init>(Lga/c;Lka/y1;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    iput-boolean p0, v0, Lka/g0;->e:Z

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lka/g0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lka/g0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lka/g0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean p1, p0, Lka/g0;->e:Z

    iget-object v0, p0, Lka/g0;->h:Lka/y1;

    invoke-virtual {v0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v1

    iget-object v2, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    const/4 v3, 0x0

    if-eqz v2, :cond_5

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-static {v2, v4, v5, v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isMainState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v2

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->e:[Ljava/lang/Integer;

    if-eqz v2, :cond_0

    aget-object v1, v1, v4

    goto :goto_0

    :cond_0
    aget-object v1, v1, v5

    :goto_0
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, -0x1

    if-nez p1, :cond_3

    if-eq v1, v3, :cond_2

    invoke-virtual {v0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p1

    iget-boolean v0, p1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T0:Z

    if-eqz v0, :cond_1

    iget p1, p1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->M:I

    goto :goto_1

    :cond_1
    iget p1, p1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L:I

    :goto_1
    if-le v1, p1, :cond_3

    :cond_2
    return-object v2

    :cond_3
    if-eq v1, v3, :cond_4

    iget-object p0, p0, Lka/g0;->i:Lga/c;

    iget-object p1, p0, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateCurrentPage(I)V

    iget-object p0, p0, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    :cond_4
    return-object v2

    :cond_5
    const-string p0, "deviceStatusSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method
