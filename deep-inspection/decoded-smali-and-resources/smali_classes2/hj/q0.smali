.class public final Lhj/q0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

.field public final synthetic h:Lhj/r0;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lhj/r0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhj/q0;->e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iput-object p2, p0, Lhj/q0;->h:Lhj/r0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lhj/q0;

    iget-object v0, p0, Lhj/q0;->e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object p0, p0, Lhj/q0;->h:Lhj/r0;

    invoke-direct {p1, v0, p0, p2}, Lhj/q0;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lhj/r0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhj/q0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhj/q0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhj/q0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lhj/q0;->e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    iget-object v2, p0, Lhj/q0;->e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object p0, p0, Lhj/q0;->h:Lhj/r0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v8, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;

    iget-object v0, p0, Lhj/r0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Lhj/r0;->l:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v3

    iget-object p0, p0, Lhj/r0;->i:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast p0, Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v4

    const/4 v5, 0x0

    const/16 v6, 0x10

    const/4 v7, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;ILandroid/view/View;ILkotlin/jvm/internal/f;)V

    invoke-virtual {p1, v8}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
