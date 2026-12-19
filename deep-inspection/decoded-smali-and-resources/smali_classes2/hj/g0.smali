.class public final Lhj/g0;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcl/g;


# instance fields
.field public final e:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final h:Lcom/honeyspace/sdk/HoneySharedData;

.field public final i:Lhj/z;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;Z)V
    .locals 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyPot"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sharedData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Lhj/g0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p2, p0, Lhj/g0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    new-instance v0, Lhj/z;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v7}, Lhj/z;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;Z)V

    iput-object v0, p0, Lhj/g0;->i:Lhj/z;

    invoke-virtual {p0}, Lhj/g0;->onCreate()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/res/Configuration;Landroid/os/Bundle;)V
    .locals 0

    iget-object p0, p0, Lhj/g0;->i:Lhj/z;

    invoke-virtual {p0, p1, p2}, Lhj/z;->onConfigurationChanged(Landroid/content/res/Configuration;Landroid/os/Bundle;)V

    return-void
.end method

.method public final b()V
    .locals 7

    iget-object v0, p0, Lhj/g0;->i:Lhj/z;

    invoke-virtual {v0}, Lhj/z;->onPause()V

    iget-object v0, p0, Lhj/g0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lhj/f0;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lhj/f0;-><init>(Lhj/g0;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final c()V
    .locals 0

    iget-object p0, p0, Lhj/g0;->i:Lhj/z;

    invoke-virtual {p0}, Lhj/z;->onPostResume()V

    return-void
.end method

.method public getObject()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lhj/g0;->i:Lhj/z;

    return-object p0
.end method

.method public getView()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public final onCreate()V
    .locals 1

    iget-object v0, p0, Lhj/g0;->i:Lhj/z;

    invoke-virtual {v0}, Lhj/z;->onCreate()V

    invoke-virtual {v0}, Lhj/z;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public final onDestroy()V
    .locals 1

    iget-object v0, p0, Lhj/g0;->i:Lhj/z;

    invoke-virtual {v0}, Lhj/z;->onDestroy()V

    iget-object p0, p0, Lhj/g0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onDestroy()V

    return-void
.end method

.method public final onResume()V
    .locals 0

    iget-object p0, p0, Lhj/g0;->i:Lhj/z;

    invoke-virtual {p0}, Lhj/z;->onResume()V

    return-void
.end method

.method public setData(Landroid/os/Bundle;)V
    .locals 0

    if-eqz p1, :cond_0

    iget-object p0, p0, Lhj/g0;->i:Lhj/z;

    invoke-virtual {p0, p1}, Lhj/z;->onReceiveContentInfo(Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method
