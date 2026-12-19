.class public final Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;
.super Lpl/a;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# static fields
.field public static final synthetic w:I


# instance fields
.field public dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeySpaceManagerContainer:Lh8/y2;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final k:Ljava/lang/String;

.field public l:Landroid/content/Context;

.field public m:Lpl/b;

.field public final n:Lmm/j;

.field public o:Lcom/honeyspace/sdk/Honey;

.field public p:Landroid/content/res/Configuration;

.field public q:Z

.field public r:I

.field public s:Landroid/view/WindowManager;

.field public t:Z

.field public final u:Leb/q0;

.field public final v:Lyi/g;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lpl/a;-><init>(I)V

    const-string v0, "OverlayAppsService"

    iput-object v0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->k:Ljava/lang/String;

    new-instance v0, Lgf/a;

    const/16 v1, 0x11

    invoke-direct {v0, v1, p0}, Lgf/a;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->n:Lmm/j;

    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->r:I

    new-instance v0, Leb/q0;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Leb/q0;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->u:Leb/q0;

    new-instance v0, Lyi/g;

    invoke-direct {v0, p0, v1}, Lyi/g;-><init>(Lcom/honeyspace/common/log/LogTag;I)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->v:Lyi/g;

    return-void
.end method


# virtual methods
.method public final c()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->n:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public final d(Landroid/content/res/Configuration;)Z
    .locals 4

    iget-object p0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->p:Landroid/content/res/Configuration;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    iget v2, p0, Landroid/content/res/Configuration;->orientation:I

    iget v3, p1, Landroid/content/res/Configuration;->orientation:I

    if-ne v2, v3, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz v2, :cond_3

    if-eqz p0, :cond_1

    iget p0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    iget p1, p1, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    if-ne p0, p1, :cond_1

    move p0, v0

    goto :goto_1

    :cond_1
    move p0, v1

    :goto_1
    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    move v0, v1

    :cond_3
    :goto_2
    return v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->k:Ljava/lang/String;

    return-object p0
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->p:Landroid/content/res/Configuration;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Service onConfigurationChanged "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->d(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->o:Lcom/honeyspace/sdk/Honey;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    iget-boolean p1, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->t:Z

    if-nez p1, :cond_1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->t:Z

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    :cond_1
    return-void
.end method

.method public final onCreate()V
    .locals 4

    invoke-super {p0}, Lpl/a;->onCreate()V

    const-string v0, "onCreate"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object v0

    const-class v2, Lpl/b;

    invoke-static {v0, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "get(\n            generat\u2026int::class.java\n        )"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lpl/b;

    iput-object v0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->m:Lpl/b;

    check-cast v0, Lgl/q;

    invoke-virtual {v0}, Lgl/q;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->c()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->notifyCloseOverlayApps(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;)V

    const-string v2, "ExecuteCloseExternal"

    invoke-static {v0, v2}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    if-eqz v2, :cond_0

    new-instance v3, Lpl/c;

    invoke-direct {v3, p0, v1}, Lpl/c;-><init>(Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->c()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    const-string v2, "TaskbarLongClickEvent"

    invoke-static {v0, v2}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    if-eqz v2, :cond_1

    new-instance v3, Lpl/d;

    invoke-direct {v3, p0, v1}, Lpl/d;-><init>(Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->c()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1
    const-string v2, "TaskbarOpenFolder"

    invoke-static {v0, v2}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    if-eqz v2, :cond_2

    new-instance v3, Lpl/e;

    invoke-direct {v3, p0, v1}, Lpl/e;-><init>(Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->c()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_2
    const-string v2, "OverlayAppsVisible"

    invoke-static {v0, v2}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_3

    new-instance v2, Lpl/f;

    invoke-direct {v2, p0, v1}, Lpl/f;-><init>(Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->c()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_3
    return-void

    :cond_4
    const-string p0, "generatedComponentManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final onDestroy()V
    .locals 3

    const-string v0, "onDestroy"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    iget-object v0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->s:Landroid/view/WindowManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->o:Lcom/honeyspace/sdk/Honey;

    if-eqz v2, :cond_0

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    invoke-interface {v0, v2}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V

    :cond_1
    sget-object v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->clearOverlayAppsInfo()V

    iget-object v0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->l:Landroid/content/Context;

    if-eqz v0, :cond_3

    iget-object v2, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->u:Leb/q0;

    invoke-virtual {v0, v2}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    invoke-static {}, Lcom/samsung/android/view/SemWindowManager;->getInstance()Lcom/samsung/android/view/SemWindowManager;

    move-result-object v0

    iget-object v2, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->v:Lyi/g;

    invoke-virtual {v0, v2}, Lcom/samsung/android/view/SemWindowManager;->unregisterFoldStateListener(Lcom/samsung/android/view/SemWindowManager$FoldStateListener;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->c()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    iget-object p0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->o:Lcom/honeyspace/sdk/Honey;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Lcom/honeyspace/sdk/Honey;->onDestroy()V

    :cond_2
    return-void

    :cond_3
    const-string p0, "windowContext"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "onStartCommand"

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v2, 0x2

    if-nez v1, :cond_0

    return v2

    :cond_0
    iget v3, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->r:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_2

    iget-object v0, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->o:Lcom/honeyspace/sdk/Honey;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/honeyspace/sdk/HoneyData;

    const/4 v4, -0x1

    const-string v3, "hideByToggle"

    invoke-static {v3}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xc

    const/4 v9, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/Honey;->updateData(Lcom/honeyspace/sdk/HoneyData;)V

    :cond_1
    return v2

    :cond_2
    const-string v3, "mode"

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->r:I

    const/16 v6, 0x7f6

    const/16 v7, 0x8b2

    const/4 v8, 0x1

    if-eq v3, v8, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    :cond_3
    move v3, v6

    goto :goto_1

    :cond_4
    :goto_0
    move v3, v7

    :goto_1
    const/4 v9, 0x0

    invoke-virtual {v0, v3, v9}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v3

    const-string v10, "createWindowContext(\n   \u2026           null\n        )"

    invoke-static {v3, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->l:Landroid/content/Context;

    iget-object v3, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    if-eqz v3, :cond_12

    invoke-static {v3, v5, v8, v9}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-class v10, Lpl/b;

    invoke-static {v3, v10}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lpl/b;

    check-cast v3, Lgl/q;

    invoke-virtual {v3}, Lgl/q;->getDataParser()Lcom/honeyspace/ui/common/parser/DataParser;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/parser/DataParser;->fillDefaultData()V

    iget-object v3, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->l:Landroid/content/Context;

    const-string v10, "windowContext"

    if-eqz v3, :cond_11

    iget-object v11, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->u:Leb/q0;

    invoke-virtual {v3, v11}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    iget-object v3, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->l:Landroid/content/Context;

    if-eqz v3, :cond_10

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->p:Landroid/content/res/Configuration;

    if-eqz v3, :cond_5

    iget v3, v3, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    const/4 v11, 0x5

    if-ne v3, v11, :cond_5

    move v3, v8

    goto :goto_2

    :cond_5
    move v3, v5

    :goto_2
    iput-boolean v3, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->q:Z

    invoke-static {}, Lcom/samsung/android/view/SemWindowManager;->getInstance()Lcom/samsung/android/view/SemWindowManager;

    move-result-object v3

    iget-object v11, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->v:Lyi/g;

    invoke-virtual {v3, v11, v9}, Lcom/samsung/android/view/SemWindowManager;->registerFoldStateListener(Lcom/samsung/android/view/SemWindowManager$FoldStateListener;Landroid/os/Handler;)V

    iget-object v3, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->honeySpaceManagerContainer:Lh8/y2;

    if-eqz v3, :cond_f

    iget-object v11, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->l:Landroid/content/Context;

    if-eqz v11, :cond_e

    invoke-virtual {v3, v11}, Lh8/y2;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v3

    iget-object v11, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->l:Landroid/content/Context;

    if-eqz v11, :cond_d

    invoke-virtual {v3, v11}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    iget-object v3, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->m:Lpl/b;

    if-eqz v3, :cond_c

    check-cast v3, Lgl/q;

    invoke-virtual {v3}, Lgl/q;->getHoneyFactory()Lcom/honeyspace/sdk/HoneyFactory;

    move-result-object v3

    new-instance v11, Lcom/honeyspace/sdk/HoneyInfo;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Lcom/honeyspace/sdk/HoneyType;->OVERLAY_APPS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v9, v12, v13}, Lcom/honeyspace/sdk/HoneyInfo;-><init>(Lcom/honeyspace/sdk/Honey;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v12, Lcom/honeyspace/sdk/HoneyData;

    const/4 v15, -0x1

    new-array v13, v8, [Ljava/lang/Object;

    aput-object v1, v13, v5

    invoke-static {v13}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x8

    const/16 v20, 0x0

    move-object v14, v12

    invoke-direct/range {v14 .. v20}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    iget-object v13, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->l:Landroid/content/Context;

    if-eqz v13, :cond_b

    invoke-interface {v3, v11, v12, v13}, Lcom/honeyspace/sdk/HoneyFactory;->create(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;Landroid/content/Context;)Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->o:Lcom/honeyspace/sdk/Honey;

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/app/SemUiSupportService;->getWindowAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    iget v10, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->r:I

    if-eq v10, v8, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v8

    if-nez v8, :cond_7

    :cond_6
    move v6, v7

    :cond_7
    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->type:I

    const-string v6, "Overlay Apps"

    invoke-virtual {v3, v6}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v3, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;

    const/16 v6, 0x11

    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    invoke-virtual {v3, v5}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    const/16 v6, 0x30

    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    const/4 v6, 0x3

    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    iget v6, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v7, 0x800000

    or-int/2addr v6, v7

    iput v6, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/app/SemUiSupportService;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-virtual {v3, v5}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {v3, v5}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-virtual {v3, v5}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    :cond_8
    const-string v3, "window"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/WindowManager;

    iput-object v3, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->s:Landroid/view/WindowManager;

    if-eqz v3, :cond_a

    iget-object v5, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->o:Lcom/honeyspace/sdk/Honey;

    if-eqz v5, :cond_9

    invoke-interface {v5}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v9

    :cond_9
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/app/SemUiSupportService;->getWindowAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v5

    invoke-interface {v3, v9, v5}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    sget-object v3, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    iget v5, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->r:I

    const-string v6, "launchTaskId"

    invoke-virtual {v1, v6, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v3, v0, v5, v1}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->setUpOverlayAppsInfo(Landroid/content/Context;II)V

    iget v0, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->r:I

    invoke-virtual {v3, v0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->setModeForSaLogging(I)V

    return v2

    :cond_b
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_c
    const-string v0, "honeySpaceEntryPoints"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_d
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_e
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_f
    const-string v0, "honeySpaceManagerContainer"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_10
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_11
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_12
    const-string v0, "generatedComponentManager"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9
.end method
