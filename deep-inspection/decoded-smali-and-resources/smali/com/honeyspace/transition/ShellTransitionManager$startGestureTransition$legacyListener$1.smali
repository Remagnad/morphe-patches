.class public final Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/shared/system/RecentsAnimationListener;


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

.field final synthetic $runner:Landroid/view/IRecentsAnimationRunner;

.field final synthetic this$0:Lcom/honeyspace/transition/ShellTransitionManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;ZZZLandroid/view/IRecentsAnimationRunner;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-boolean p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->$byKey:Z

    iput-boolean p3, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->$homeIsOnTop:Z

    iput-boolean p4, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->$isRecentsStart:Z

    iput-object p5, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->$runner:Landroid/view/IRecentsAnimationRunner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCanceled(Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/systemui/shared/recents/model/ThumbnailData;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const-string v0, "legacy onAnimationCanceled"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->$runner:Landroid/view/IRecentsAnimationRunner;

    const/4 p1, 0x0

    invoke-interface {p0, p1, p1}, Landroid/view/IRecentsAnimationRunner;->onAnimationCanceled([I[Landroid/window/TaskSnapshot;)V

    return-void
.end method

.method public onAnimationStart(Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 17

    move-object/from16 v0, p0

    const-string v1, "p0"

    move-object/from16 v7, p1

    invoke-static {v7, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const-string v2, "legacy onAnimationStart"

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    new-instance v10, Lcom/honeyspace/transition/remote/RecentsAnimationController;

    iget-boolean v3, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->$byKey:Z

    iget-boolean v4, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->$homeIsOnTop:Z

    iget-boolean v5, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->$isRecentsStart:Z

    iget-object v2, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-virtual {v2}, Lcom/honeyspace/transition/ShellTransitionManager;->getScreenMgr()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v6

    iget-object v2, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {v2}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getScope$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    iget-object v2, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {v2}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getTransitionDispatcher$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v9

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/honeyspace/transition/remote/RecentsAnimationController;-><init>(ZZZLcom/honeyspace/sdk/HoneyScreenManager;Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    invoke-static {v1, v10}, Lcom/honeyspace/transition/ShellTransitionManager;->access$setRecentsAnimationController$p(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/transition/remote/RecentsAnimationController;)V

    iget-object v11, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->$runner:Landroid/view/IRecentsAnimationRunner;

    const/4 v12, 0x0

    move-object/from16 v13, p2

    move-object/from16 v14, p3

    move-object/from16 v15, p4

    move-object/from16 v16, p5

    invoke-interface/range {v11 .. v16}, Landroid/view/IRecentsAnimationRunner;->onAnimationStart(Landroid/view/IRecentsAnimationController;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    return-void
.end method

.method public onTasksAppeared([Landroid/view/RemoteAnimationTarget;)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const-string v1, "legacy onTasksAppeared"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;->$runner:Landroid/view/IRecentsAnimationRunner;

    invoke-interface {p0, p1}, Landroid/view/IRecentsAnimationRunner;->onTasksAppeared([Landroid/view/RemoteAnimationTarget;)V

    return-void
.end method
