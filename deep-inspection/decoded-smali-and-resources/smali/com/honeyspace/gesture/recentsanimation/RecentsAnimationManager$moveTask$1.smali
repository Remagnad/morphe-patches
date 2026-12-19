.class final Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$moveTask$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->moveTask(Lcom/honeyspace/sdk/source/entity/LeashTask;)V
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
.field final synthetic $leashInfo:Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

.field final synthetic $leashTask:Lcom/honeyspace/sdk/source/entity/LeashTask;

.field final synthetic this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lcom/honeyspace/sdk/source/entity/LeashTask;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$moveTask$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$moveTask$1;->$leashTask:Lcom/honeyspace/sdk/source/entity/LeashTask;

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$moveTask$1;->$leashInfo:Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/graphics/RectF;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$moveTask$1;->invoke(Landroid/graphics/RectF;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Landroid/graphics/RectF;)V
    .locals 5

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$moveTask$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getTopTasksDrawCallback$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lum/c;

    move-result-object v0

    invoke-interface {v0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$moveTask$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getLeashUpdater$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$moveTask$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    iget-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$moveTask$1;->$leashTask:Lcom/honeyspace/sdk/source/entity/LeashTask;

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$moveTask$1;->$leashInfo:Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    .line 4
    invoke-static {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getSetWindowBoundsInsets$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Ljava/util/function/Consumer;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-static {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getLeashUpdater$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 5
    :cond_0
    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/LeashTask;->getTargetView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 6
    invoke-static {v1, v2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$setTargetView$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Landroid/view/View;)V

    .line 7
    :cond_1
    invoke-static {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getWindowBounds(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v2

    invoke-static {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getTargetView$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, p1, v2, p0, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->updateAppTarget(Landroid/graphics/RectF;Lcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;Landroid/view/View;)V

    :cond_2
    return-void
.end method
