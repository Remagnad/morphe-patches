.class public final Lhj/k0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

.field public final synthetic h:Lhj/m0;

.field public final synthetic i:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lhj/m0;Landroid/view/View;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhj/k0;->e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iput-object p2, p0, Lhj/k0;->h:Lhj/m0;

    iput-object p3, p0, Lhj/k0;->i:Landroid/view/View;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lhj/k0;

    iget-object v0, p0, Lhj/k0;->h:Lhj/m0;

    iget-object v1, p0, Lhj/k0;->i:Landroid/view/View;

    iget-object p0, p0, Lhj/k0;->e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-direct {p1, p0, v0, v1, p2}, Lhj/k0;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lhj/m0;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhj/k0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhj/k0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhj/k0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lhj/k0;->e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    iget-object v1, p0, Lhj/k0;->h:Lhj/m0;

    iget-object p0, p0, Lhj/k0;->i:Landroid/view/View;

    invoke-static {v1, p1, p0}, Lhj/m0;->c(Lhj/m0;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Landroid/view/View;)Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
