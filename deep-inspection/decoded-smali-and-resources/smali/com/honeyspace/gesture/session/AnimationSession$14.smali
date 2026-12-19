.class final Lcom/honeyspace/gesture/session/AnimationSession$14;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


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
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/session/AnimationSession;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/session/AnimationSession;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$14;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/AnimationSession$14;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$14;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/session/AnimationSession;->access$setRunningTask$p(Lcom/honeyspace/gesture/session/AnimationSession;I)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$14;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v0}, Lcom/honeyspace/gesture/session/AnimationSession;->access$getTaskViewInteraction$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->setRunningTaskInfo(I)V

    .line 4
    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$14;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v0}, Lcom/honeyspace/gesture/session/AnimationSession;->access$getTaskViewInteraction$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->removeOverlayWindow()V

    .line 5
    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$14;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v0}, Lcom/honeyspace/gesture/session/AnimationSession;->access$getRecentInteraction$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->onFinishRecentAnimation()V

    .line 6
    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$14;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v0}, Lcom/honeyspace/gesture/session/AnimationSession;->access$getHomeQuickSwitchSession$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->finish()V

    .line 7
    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$14;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    sget-object v1, Lnm/o;->e:Lnm/o;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/session/AnimationSession;->access$setTaskList$p(Lcom/honeyspace/gesture/session/AnimationSession;Ljava/util/List;)V

    .line 8
    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$14;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/session/AnimationSession;->access$setHomeIsOnTop$p(Lcom/honeyspace/gesture/session/AnimationSession;Z)V

    .line 9
    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$14;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/Session;->close()V

    .line 10
    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$14;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v0}, Lcom/honeyspace/gesture/session/AnimationSession;->access$getToggleRecentsCallback$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lum/a;

    move-result-object v0

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    .line 11
    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$14;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    sget-object v0, Lcom/honeyspace/gesture/session/AnimationSession$14$1;->INSTANCE:Lcom/honeyspace/gesture/session/AnimationSession$14$1;

    invoke-static {p0, v0}, Lcom/honeyspace/gesture/session/AnimationSession;->access$setToggleRecentsCallback$p(Lcom/honeyspace/gesture/session/AnimationSession;Lum/a;)V

    return-void
.end method
