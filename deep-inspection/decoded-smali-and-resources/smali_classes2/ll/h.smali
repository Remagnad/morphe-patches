.class public final Lll/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;)V
    .locals 0

    iput-object p1, p0, Lll/h;->e:Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    check-cast p1, Lmm/n;

    invoke-static {}, Lcom/android/systemui/shared/system/InputConsumerController;->getRecentsAnimationInputConsumer()Lcom/android/systemui/shared/system/InputConsumerController;

    move-result-object p1

    iget-object p0, p0, Lll/h;->e:Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;

    iget-object p2, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->inputConsumerProxy:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    const/4 v0, 0x0

    if-eqz p2, :cond_6

    invoke-virtual {p2, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->setController(Lcom/android/systemui/shared/system/InputConsumerController;)V

    invoke-virtual {p1}, Lcom/android/systemui/shared/system/InputConsumerController;->registerInputConsumer()V

    iput-object p1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->m:Lcom/android/systemui/shared/system/InputConsumerController;

    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_EXTRA_DISPLAY()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/android/systemui/shared/system/InputConsumerController;->getRecentsAnimationInputConsumer()Lcom/android/systemui/shared/system/InputConsumerController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/systemui/shared/system/InputConsumerController;->registerSubDisplayInputConsumer()V

    iput-object p1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->p:Lcom/android/systemui/shared/system/InputConsumerController;

    :cond_0
    invoke-static {p0}, Lcom/android/systemui/shared/launcher/ContextUtils;->getUserId(Landroid/content/Context;)I

    move-result p1

    if-lez p1, :cond_1

    const-string p1, "isProKioskMode, not default user"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/samsung/android/knox/custom/CustomDeviceManager;->getInstance()Lcom/samsung/android/knox/custom/CustomDeviceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/android/knox/custom/CustomDeviceManager;->getProKioskManager()Lcom/samsung/android/knox/custom/ProKioskManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/android/knox/custom/ProKioskManager;->getProKioskState()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string p1, "isProKioskMode, SecurityException"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_2

    const-string p1, "proKioskMode enable"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isIncludeDialogBeforeLauncher()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "preloadOverview return: includeDialogBeforeLauncher"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    const-string p1, "preloadOverview"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v1

    iget-object p1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->roleComponentObserverProvider:Ljavax/inject/Provider;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->getRecentIntent()Landroid/content/Intent;

    move-result-object v2

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v7}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->startRecentsActivity(Landroid/content/Intent;JLcom/android/systemui/shared/system/RecentsAnimationListener;Ljava/util/function/Consumer;Landroid/os/Handler;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->b()Lcom/honeyspace/gesture/GestureInputHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getTaskViewInteraction()Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->addGestureTaskOverlay()V

    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_4
    const-string p0, "roleComponentObserverProvider"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5
    const-string p0, "topTaskUseCase"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_6
    const-string p0, "inputConsumerProxy"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method
