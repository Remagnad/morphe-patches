.class public final Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;
.super Landroid/view/IRecentsAnimationRunner$Stub;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->startSubHomeGestureTransition()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    invoke-direct {p0}, Landroid/view/IRecentsAnimationRunner$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCanceled([I[Landroid/window/TaskSnapshot;)V
    .locals 0

    iget-object p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    const-string p2, "onAnimationCanceled"

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$setRecentsAnimationController$p(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    invoke-static {p0, p2}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$setAppTargets$p(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;[Landroid/view/RemoteAnimationTarget;)V

    return-void
.end method

.method public onAnimationStart(Landroid/view/IRecentsAnimationController;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 2

    iget-object p3, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    const-string p4, "onAnimationStart"

    invoke-static {p3, p4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    new-instance p4, Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;

    invoke-direct {p4, p1}, Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;-><init>(Landroid/view/IRecentsAnimationController;)V

    invoke-static {p3, p4}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$setRecentsAnimationController$p(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    invoke-static {p1, p2}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$setAppTargets$p(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;[Landroid/view/RemoteAnimationTarget;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    invoke-static {p1}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$getAppTargets$p(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)[Landroid/view/RemoteAnimationTarget;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    array-length p3, p1

    const/4 p4, 0x0

    :goto_0
    if-ge p4, p3, :cond_0

    aget-object p5, p1, p4

    iget-object p5, p5, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "target="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p2, p5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    invoke-static {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$getStateCallbacks$p(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->Companion:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;->getSTATE_ANIMATION_STARTED()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void
.end method

.method public onTasksAppeared([Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    const-string p1, "onTasksAppeared"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
