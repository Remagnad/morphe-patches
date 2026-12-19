.class public final Lka/q0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lka/y1;


# direct methods
.method public constructor <init>(Lka/y1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lka/q0;->h:Lka/y1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lka/q0;

    iget-object p0, p0, Lka/q0;->h:Lka/y1;

    invoke-direct {v0, p0, p2}, Lka/q0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lka/q0;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/BaseItem;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lka/q0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lka/q0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lka/q0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lka/q0;->e:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object p0, p0, Lka/q0;->h:Lka/y1;

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "item"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lha/c;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v2, -0x1

    invoke-direct {v1, p1, v2, v2}, Lha/c;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;II)V

    iget-object p1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0, p1, v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->m(Ljava/util/ArrayList;Lha/e;)V

    iget-object p1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v0, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    iget p1, v1, Lha/c;->h:I

    iget-object p0, p0, Lka/y1;->v:Lga/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    const-string p0, "applistContainerBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
