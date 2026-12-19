.class public final Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/session/AnimationSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "HomeQuickSwitchSession"
.end annotation


# instance fields
.field private doLaunchTask:Z

.field private homeQuickSwitchAnimationJob:Lkotlinx/coroutines/Job;

.field private isFollowingInputRunning:Z

.field private isRunning:Z

.field final synthetic this$0:Lcom/honeyspace/gesture/session/AnimationSession;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/session/AnimationSession;ZZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZ)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-boolean p2, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isRunning:Z

    .line 3
    iput-boolean p3, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isFollowingInputRunning:Z

    .line 4
    iput-boolean p4, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->doLaunchTask:Z

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/gesture/session/AnimationSession;ZZZILkotlin/jvm/internal/f;)V
    .locals 1

    and-int/lit8 p6, p5, 0x1

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move p2, v0

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    move p3, v0

    :cond_1
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_2

    move p4, v0

    .line 5
    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;ZZZ)V

    return-void
.end method


# virtual methods
.method public final finish()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->homeQuickSwitchAnimationJob:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v0}, Lcom/honeyspace/gesture/session/AnimationSession;->access$getRecentsAnimationAction$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->startHomeQuickSwitchAnimation(FZ)V

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->homeQuickSwitchAnimationJob:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isRunning:Z

    iput-boolean v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isFollowingInputRunning:Z

    iput-boolean v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->doLaunchTask:Z

    return-void
.end method

.method public final getDoLaunchTask()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->doLaunchTask:Z

    return p0
.end method

.method public final getGoingToDestination()Z
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isRunning:Z

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->doLaunchTask:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final getHomeQuickSwitchAnimationJob()Lkotlinx/coroutines/Job;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->homeQuickSwitchAnimationJob:Lkotlinx/coroutines/Job;

    return-object p0
.end method

.method public final getNeedApplyExtraDisplacement()Z
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isRunning:Z

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isFollowingInputRunning:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isFollowingInputRunning()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isFollowingInputRunning:Z

    return p0
.end method

.method public final isRunning()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isRunning:Z

    return p0
.end method

.method public final setDoLaunchTask(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->doLaunchTask:Z

    return-void
.end method

.method public final setFollowingInputRunning(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isFollowingInputRunning:Z

    return-void
.end method

.method public final setHomeQuickSwitchAnimationJob(Lkotlinx/coroutines/Job;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->homeQuickSwitchAnimationJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setRunning(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isRunning:Z

    return-void
.end method
