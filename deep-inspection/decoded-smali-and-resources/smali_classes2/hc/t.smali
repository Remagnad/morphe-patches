.class public final Lhc/t;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lhc/h0;

.field public final synthetic h:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

.field public final synthetic i:Landroid/view/View;


# direct methods
.method public constructor <init>(Lhc/h0;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Landroid/view/View;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhc/t;->e:Lhc/h0;

    iput-object p2, p0, Lhc/t;->h:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iput-object p3, p0, Lhc/t;->i:Landroid/view/View;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lhc/t;

    iget-object v0, p0, Lhc/t;->h:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object v1, p0, Lhc/t;->i:Landroid/view/View;

    iget-object p0, p0, Lhc/t;->e:Lhc/h0;

    invoke-direct {p1, p0, v0, v1, p2}, Lhc/t;-><init>(Lhc/h0;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhc/t;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhc/t;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhc/t;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lhc/t;->e:Lhc/h0;

    iget-object v0, p1, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfc/m;

    if-eqz v0, :cond_0

    iget-object v6, p0, Lhc/t;->i:Landroid/view/View;

    iget-object v3, p0, Lhc/t;->h:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    new-instance v7, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;

    iget-object v1, p1, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object p1, p1, Lhc/h0;->k:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v4

    iget-object p1, v0, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v5

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;ILandroid/view/View;)V

    invoke-virtual {p0, v7}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
