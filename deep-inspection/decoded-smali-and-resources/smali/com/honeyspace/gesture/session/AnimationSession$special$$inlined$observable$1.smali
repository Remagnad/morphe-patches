.class public final Lcom/honeyspace/gesture/session/AnimationSession$special$$inlined$observable$1;
.super Lxm/b;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/session/AnimationSession;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lxm/b;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/session/AnimationSession;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lcom/honeyspace/gesture/session/AnimationSession;)V
    .locals 0

    iput-object p2, p0, Lcom/honeyspace/gesture/session/AnimationSession$special$$inlined$observable$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-direct {p0, p1}, Lxm/b;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public afterChange(Lbn/o;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lbn/o;",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ")V"
        }
    .end annotation

    const-string v0, "property"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    iget-object p2, p0, Lcom/honeyspace/gesture/session/AnimationSession$special$$inlined$observable$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "taskListView appeared : "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p2, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    invoke-virtual {p2, p1}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->animationSpeed(Z)V

    iget-object p2, p0, Lcom/honeyspace/gesture/session/AnimationSession$special$$inlined$observable$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {p2}, Lcom/honeyspace/gesture/session/AnimationSession;->access$getRecentInteraction$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    move-result-object p2

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$special$$inlined$observable$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {p0}, Lcom/honeyspace/gesture/session/AnimationSession;->access$getTopTaskUseCase$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isHomeTask()Z

    move-result p0

    invoke-virtual {p2, p1, p0}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->gestureTaskListViewAppeared(ZZ)V

    return-void
.end method
