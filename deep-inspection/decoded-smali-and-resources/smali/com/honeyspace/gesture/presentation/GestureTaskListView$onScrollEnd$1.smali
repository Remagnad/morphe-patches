.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$onScrollEnd$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView;->onScrollEnd()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic $targetSceneView:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onScrollEnd$1;->$targetSceneView:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    iput-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onScrollEnd$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onScrollEnd$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 5

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onScrollEnd$1;->$targetSceneView:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRunningFreeForm()Z

    move-result v0

    .line 3
    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onScrollEnd$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {v1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getTopTaskUseCase$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isHomeTask()Z

    move-result v1

    .line 4
    iget-object v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onScrollEnd$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "launchTask end "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-nez v0, :cond_0

    if-eqz v1, :cond_1

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onScrollEnd$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {v0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getTaskViewMoveListener$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->removeOverlayWindow()V

    .line 6
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$onScrollEnd$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getTaskViewMoveListener$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->requestFinishRecentsAnimation()V

    :cond_1
    return-void
.end method
