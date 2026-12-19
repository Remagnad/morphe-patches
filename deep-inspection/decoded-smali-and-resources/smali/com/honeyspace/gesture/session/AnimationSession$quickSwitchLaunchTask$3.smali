.class final Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$3;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/session/AnimationSession;->quickSwitchLaunchTask(ZLandroid/graphics/Point;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $direction:Z

.field final synthetic this$0:Lcom/honeyspace/gesture/session/AnimationSession;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/session/AnimationSession;Z)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$3;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    iput-boolean p2, p0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$3;->$direction:Z

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$3;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$3;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v0}, Lcom/honeyspace/gesture/session/AnimationSession;->access$getTaskViewInteraction$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    move-result-object v0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$3;->$direction:Z

    invoke-virtual {v0, p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->startQuickSwitchWithThreeFinger(Z)V

    return-void
.end method
