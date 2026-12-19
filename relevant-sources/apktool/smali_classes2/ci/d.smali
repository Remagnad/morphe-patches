.class public final Lci/d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

.field public final synthetic h:Landroid/content/Context;

.field public final synthetic i:Lcom/honeyspace/sdk/source/entity/PairAppsItem;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lci/d;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    iput-object p2, p0, Lci/d;->h:Landroid/content/Context;

    iput-object p3, p0, Lci/d;->i:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lci/d;

    iget-object v0, p0, Lci/d;->h:Landroid/content/Context;

    iget-object v1, p0, Lci/d;->i:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object p0, p0, Lci/d;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    invoke-direct {p1, p0, v0, v1, p2}, Lci/d;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lci/d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lci/d;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lci/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, p0, Lci/d;->i:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object p1, p0, Lci/d;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    iget-object v0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->l:Lci/b;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    goto :goto_0

    :cond_0
    new-instance v8, Lci/b;

    new-instance v9, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;

    iget-object v0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    const/4 v10, 0x0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v3

    iget-object v0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->settingUtils:Lpi/k;

    if-eqz v0, :cond_3

    iget-object p0, p0, Lci/d;->h:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Lpi/k;->d(Landroid/content/Context;Z)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {p0, v0, v1}, Lzl/b;->J(Landroid/content/Context;II)I

    move-result v4

    const/4 v5, 0x0

    const/16 v6, 0x10

    const/4 v7, 0x0

    move-object v0, v9

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;ILandroid/view/View;ILkotlin/jvm/internal/f;)V

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->get()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p1, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz v1, :cond_2

    sget-object v2, Lki/a;->a:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-interface {v1, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-direct {v8, v1, p0, v0}, Lci/b;-><init>(ILandroid/content/Context;Landroid/graphics/drawable/Drawable;)V

    iput-object v8, p1, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->l:Lci/b;

    :goto_0
    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->l:Lci/b;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lci/b;->show()V

    :cond_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_2
    const-string p0, "globalSettingsDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_3
    const-string p0, "settingUtils"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_4
    const-string p0, "honeySystemSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10
.end method
