.class final Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startPipTransition(Landroid/view/RemoteAnimationTarget;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic $destinationBounds:Landroid/graphics/Rect;

.field final synthetic $startBounds:Landroid/graphics/RectF;

.field final synthetic $target:Landroid/view/RemoteAnimationTarget;

.field final synthetic this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Landroid/graphics/RectF;Landroid/graphics/Rect;Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->$startBounds:Landroid/graphics/RectF;

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->$destinationBounds:Landroid/graphics/Rect;

    iput-object p4, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->$target:Landroid/view/RemoteAnimationTarget;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/view/SurfaceControl;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->invoke(Landroid/view/SurfaceControl;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Landroid/view/SurfaceControl;)V
    .locals 5

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    const-string v1, "startCloseAnimation to Pip onAnimationEnd"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->$startBounds:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->$destinationBounds:Landroid/graphics/Rect;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "start = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", target = "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 4
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getPip()Lcom/android/wm/shell/pip/d;

    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getTaskId()I

    move-result v1

    .line 6
    iget-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->$target:Landroid/view/RemoteAnimationTarget;

    if-eqz v2, :cond_0

    iget-object v2, v2, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    if-eqz v2, :cond_0

    iget-object v2, v2, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 7
    :goto_0
    iget-object v3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->$destinationBounds:Landroid/graphics/Rect;

    .line 8
    invoke-interface {v0, v1, v2, v3, p1}, Lcom/android/wm/shell/pip/d;->B(ILandroid/content/ComponentName;Landroid/graphics/Rect;Landroid/view/SurfaceControl;)V

    .line 9
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getSystemController(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    .line 10
    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getTaskId()I

    move-result v1

    .line 11
    iget-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {v2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getSystemController(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemController;->getPipTransaction()Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    .line 12
    invoke-interface {v0, v1, v2, p1}, Lcom/honeyspace/sdk/HoneySystemController;->setFinishTaskTransaction(ILandroid/window/PictureInPictureSurfaceTransaction;Landroid/view/SurfaceControl;)V

    .line 13
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_HOME_PIP_ANIMATION_END()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void
.end method
