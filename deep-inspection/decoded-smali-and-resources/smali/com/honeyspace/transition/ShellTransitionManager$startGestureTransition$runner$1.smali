.class public final Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;
.super Landroid/view/IRecentsAnimationRunner$Stub;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/ShellTransitionManager;->startGestureTransition(ZZILandroid/content/Intent;Lcom/honeyspace/sdk/transition/RecentsAnimation;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $byKey:Z

.field final synthetic $homeIsOnTop:Z

.field final synthetic $isRecentsStart:Z

.field final synthetic $launcherOrientation:I

.field final synthetic $listener:Lcom/honeyspace/sdk/transition/RecentsAnimation;

.field final synthetic this$0:Lcom/honeyspace/transition/ShellTransitionManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;ZZZLcom/honeyspace/sdk/transition/RecentsAnimation;I)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-boolean p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->$byKey:Z

    iput-boolean p3, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->$homeIsOnTop:Z

    iput-boolean p4, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->$isRecentsStart:Z

    iput-object p5, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->$listener:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    iput p6, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->$launcherOrientation:I

    invoke-direct {p0}, Landroid/view/IRecentsAnimationRunner$Stub;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/transition/ShellTransitionManager;ZZZLandroid/view/IRecentsAnimationController;Lcom/honeyspace/sdk/transition/RecentsAnimation;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 0

    invoke-static/range {p0 .. p9}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->onAnimationStart$lambda$0(Lcom/honeyspace/transition/ShellTransitionManager;ZZZLandroid/view/IRecentsAnimationController;Lcom/honeyspace/sdk/transition/RecentsAnimation;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    return-void
.end method

.method public static synthetic b(Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->onAnimationStart$lambda$1(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final onAnimationStart$lambda$0(Lcom/honeyspace/transition/ShellTransitionManager;ZZZLandroid/view/IRecentsAnimationController;Lcom/honeyspace/sdk/transition/RecentsAnimation;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 15

    move-object v1, p0

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$listener"

    move-object/from16 v2, p5

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$apps"

    move-object/from16 v3, p6

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$wallpapers"

    move-object/from16 v4, p7

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$homeContentInsets"

    move-object/from16 v5, p8

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$minimizedHomeBounds"

    move-object/from16 v6, p9

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getENABLE_SHELL_TRANSITIONS$cp()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/honeyspace/transition/remote/RecentsAnimationController;

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getScreenMgr()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v11

    new-instance v12, Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;

    move-object/from16 v7, p4

    invoke-direct {v12, v7}, Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;-><init>(Landroid/view/IRecentsAnimationController;)V

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getScope$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v13

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getTransitionDispatcher$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v14

    move-object v7, v0

    move/from16 v8, p1

    move/from16 v9, p2

    move/from16 v10, p3

    invoke-direct/range {v7 .. v14}, Lcom/honeyspace/transition/remote/RecentsAnimationController;-><init>(ZZZLcom/honeyspace/sdk/HoneyScreenManager;Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    invoke-static {p0, v0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$setRecentsAnimationController$p(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/transition/remote/RecentsAnimationController;)V

    :cond_0
    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getScope$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getTransitionDispatcher$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v9

    const/4 v10, 0x0

    new-instance v11, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;

    const/4 v7, 0x0

    move-object v0, v11

    move-object v1, p0

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/RecentsAnimation;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x2

    const/4 v1, 0x0

    move-object p0, v8

    move-object/from16 p1, v9

    move-object/from16 p2, v10

    move-object/from16 p3, v11

    move/from16 p4, v0

    move-object/from16 p5, v1

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private static final onAnimationStart$lambda$1(Ljava/lang/Runnable;)V
    .locals 1

    const-string v0, "$startRunnable"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method public onAnimationCanceled([I[Landroid/window/TaskSnapshot;)V
    .locals 6

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const-string p2, "startGestureTransition, onAnimationCanceled"

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {p1}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getScope$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {p1}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getMainImmediateDispatcher$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->$listener:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    const/4 p2, 0x0

    invoke-direct {v3, p1, p0, p2}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/RecentsAnimation;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onAnimationStart(Landroid/view/IRecentsAnimationController;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 14

    move-object v0, p0

    const-string v1, "apps"

    move-object/from16 v9, p2

    invoke-static {v9, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "wallpapers"

    move-object/from16 v10, p3

    invoke-static {v10, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "homeContentInsets"

    move-object/from16 v11, p4

    invoke-static {v11, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "minimizedHomeBounds"

    move-object/from16 v12, p5

    invoke-static {v12, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {v1}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getScope$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "startGestureTransition, onAnimationStart, scope:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iget-boolean v4, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->$byKey:Z

    iget-boolean v5, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->$homeIsOnTop:Z

    iget-boolean v6, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->$isRecentsStart:Z

    iget-object v8, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->$listener:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    new-instance v13, Lcom/honeyspace/transition/i;

    move-object v2, v13

    move-object v3, v1

    move-object v7, p1

    invoke-direct/range {v2 .. v12}, Lcom/honeyspace/transition/i;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;ZZZLandroid/view/IRecentsAnimationController;Lcom/honeyspace/sdk/transition/RecentsAnimation;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    invoke-virtual {v1}, Lcom/honeyspace/transition/ShellTransitionManager;->getOpenTransitionInfo()Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getProgress()Lmm/f;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, v1, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    cmpl-float v2, v1, v2

    if-lez v2, :cond_2

    const v2, 0x3e99999a    # 0.3f

    cmpg-float v3, v1, v2

    if-gez v3, :cond_2

    iget-object v0, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager;->getOpenTransitionInfo()Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getProgress()Lmm/f;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    goto :goto_1

    :cond_1
    const-wide/16 v3, 0x0

    :goto_1
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v5, Lcom/honeyspace/transition/c;

    const/4 v6, 0x5

    invoke-direct {v5, v6, v13}, Lcom/honeyspace/transition/c;-><init>(ILjava/lang/Object;)V

    long-to-float v3, v3

    sub-float/2addr v2, v1

    mul-float/2addr v2, v3

    float-to-long v1, v2

    invoke-virtual {v0, v5, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_2
    iget-object v1, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {v1}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getScope$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v0, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {v0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getMainImmediateDispatcher$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$2;

    const/4 v4, 0x0

    invoke-direct {v3, v13, v4}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$2;-><init>(Ljava/lang/Runnable;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object p0, v1

    move-object p1, v0

    move-object/from16 p2, v2

    move-object/from16 p3, v3

    move/from16 p4, v4

    move-object/from16 p5, v5

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onTasksAppeared([Landroid/view/RemoteAnimationTarget;)V
    .locals 10

    const-string v0, "apps"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const-string v1, "startGestureTransition, onTasksAppeared"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {v0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getScope$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {v0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getMainImmediateDispatcher$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    const/4 v3, 0x0

    new-instance v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onTasksAppeared$1;

    iget-object v5, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iget v6, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->$launcherOrientation:I

    iget-object v8, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->$listener:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    const/4 v9, 0x0

    move-object v4, v0

    move-object v7, p1

    invoke-direct/range {v4 .. v9}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onTasksAppeared$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;I[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/sdk/transition/RecentsAnimation;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
