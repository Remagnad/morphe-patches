.class public final Lcom/honeyspace/dexservice/SecondaryLauncher;
.super Lx8/e;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# instance fields
.field public dexModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeySpaceManagerContainer:Lh8/y2;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final j:Ljava/lang/String;

.field public final k:Lmm/j;

.field public mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lx8/e;-><init>()V

    const-string v0, "SecondaryLauncher"

    iput-object v0, p0, Lcom/honeyspace/dexservice/SecondaryLauncher;->j:Ljava/lang/String;

    new-instance v0, Lg1/y;

    const/16 v1, 0x19

    invoke-direct {v0, v1, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/dexservice/SecondaryLauncher;->k:Lmm/j;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/dexservice/SecondaryLauncher;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 5

    invoke-super {p0, p1}, Landroidx/activity/i;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "lifecycle_onCreate"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Activity;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x400

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    const v1, 0x7f0d0052

    invoke-virtual {p0, v1}, Landroidx/activity/i;->setContentView(I)V

    iget-object v1, p0, Lcom/honeyspace/dexservice/SecondaryLauncher;->k:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/Display;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/honeyspace/dexservice/SecondaryLauncher;->honeySpaceManagerContainer:Lh8/y2;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    const-string v4, "window"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, p0, v3, p1}, Lh8/y2;->g(Landroid/content/Context;Landroid/view/Window;Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/honeyspace/dexservice/SecondaryLauncher;->dexModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->getDexModeState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance v1, Lg1/w;

    invoke-direct {v1, p1, v0}, Lg1/w;-><init>(Lkotlinx/coroutines/flow/Flow;I)V

    new-instance p1, Lx8/g;

    invoke-direct {p1, p0, v2}, Lx8/g;-><init>(Lcom/honeyspace/dexservice/SecondaryLauncher;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, p1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_0
    const-string p0, "dexModeHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    const-string p0, "honeySpaceManagerContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    :goto_0
    return-void
.end method

.method public final onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    const-string v0, "lifecycle_onDestroy"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
