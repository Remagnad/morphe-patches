.class public final Lcom/honeyspace/transition/remote/RecentsAnimationController;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/remote/RecentsAnimationController$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/transition/remote/RecentsAnimationController$Companion;

.field public static final SINGLE_FRAME_MS:J = 0x8L


# instance fields
.field private final byKey:Z

.field private final controller:Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;

.field private final homeIsOnTop:Z

.field private final isRecentsStarted:Z

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

.field private final tag:Ljava/lang/String;

.field private final transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/transition/remote/RecentsAnimationController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/remote/RecentsAnimationController$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->Companion:Lcom/honeyspace/transition/remote/RecentsAnimationController$Companion;

    return-void
.end method

.method public constructor <init>(ZZZLcom/honeyspace/sdk/HoneyScreenManager;Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1

    const-string v0, "screenMgr"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "controller"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionDispatcher"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->byKey:Z

    iput-boolean p2, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->homeIsOnTop:Z

    iput-boolean p3, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->isRecentsStarted:Z

    iput-object p4, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p5, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->controller:Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;

    iput-object p6, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p7, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const-string p1, "RecentsAnimationController"

    iput-object p1, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->tag:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$getController$p(Lcom/honeyspace/transition/remote/RecentsAnimationController;)Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->controller:Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;

    return-object p0
.end method

.method public static final synthetic access$getHomeIsOnTop$p(Lcom/honeyspace/transition/remote/RecentsAnimationController;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->homeIsOnTop:Z

    return p0
.end method

.method public static final synthetic access$getScreenMgr$p(Lcom/honeyspace/transition/remote/RecentsAnimationController;)Lcom/honeyspace/sdk/HoneyScreenManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    return-object p0
.end method

.method public static final synthetic access$isRecentsStarted$p(Lcom/honeyspace/transition/remote/RecentsAnimationController;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->isRecentsStarted:Z

    return p0
.end method

.method private final getNeedRecentTransitionState()Z
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->homeIsOnTop:Z

    if-nez v0, :cond_0

    iget-boolean p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->byKey:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public final cancel()V
    .locals 4

    const-string v0, "cancel"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->isRecentsStarted:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/transition/remote/RecentsAnimationController;->getNeedRecentTransitionState()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v0, Lcom/honeyspace/sdk/RecentScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$Normal;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {p0, v0, v3, v1, v2}, Lcom/honeyspace/sdk/transition/ContentsAnimation$DefaultImpls;->updateBackground$default(Lcom/honeyspace/sdk/transition/ContentsAnimation;Lcom/honeyspace/sdk/HoneyState;ZILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final enableInputConsumer()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/transition/remote/RecentsAnimationController$enableInputConsumer$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/transition/remote/RecentsAnimationController$enableInputConsumer$1;-><init>(Lcom/honeyspace/transition/remote/RecentsAnimationController;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final finish(ZZ)V
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "finish, toHome = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", sendUserLeaveHint = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, p2, v0}, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1;-><init>(Lcom/honeyspace/transition/remote/RecentsAnimationController;ZZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final getScreenshotTask(I)Lcom/android/systemui/shared/recents/model/ThumbnailData;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getScreenshotTask, taskId = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->controller:Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;

    invoke-virtual {p0, p1}, Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;->screenshotTask(I)Lcom/android/systemui/shared/recents/model/ThumbnailData;

    move-result-object p0

    const-string p1, "controller.screenshotTask(taskId)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final setFinishTaskTransaction(ILandroid/window/PictureInPictureSurfaceTransaction;Landroid/view/SurfaceControl;)V
    .locals 2

    const-string v0, "finishTransaction"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setFinishTaskTransaction, taskId = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->controller:Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;->setFinishTaskTransaction(ILandroid/window/PictureInPictureSurfaceTransaction;Landroid/view/SurfaceControl;)V

    return-void
.end method

.method public final setWillFinishToHome(Z)V
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setWillFinishToHome "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/transition/remote/RecentsAnimationController$setWillFinishToHome$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/transition/remote/RecentsAnimationController$setWillFinishToHome$1;-><init>(Lcom/honeyspace/transition/remote/RecentsAnimationController;ZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final start()V
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->isRecentsStarted:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "start, isRecentsStarted: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->isRecentsStarted:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/transition/remote/RecentsAnimationController;->getNeedRecentTransitionState()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v0, Lcom/honeyspace/sdk/RecentScreen$Transition;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$Transition;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {p0, v0, v3, v1, v2}, Lcom/honeyspace/sdk/transition/ContentsAnimation$DefaultImpls;->updateBackground$default(Lcom/honeyspace/sdk/transition/ContentsAnimation;Lcom/honeyspace/sdk/HoneyState;ZILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Transition;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Transition;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_1
    :goto_0
    return-void
.end method
