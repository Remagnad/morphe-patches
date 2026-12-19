.class final Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$requestFinishRecentsAnimation$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->requestFinishRecentsAnimation()V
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
.field final synthetic this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$requestFinishRecentsAnimation$1;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$requestFinishRecentsAnimation$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$requestFinishRecentsAnimation$1;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->access$setRunningTaskInfo(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;I)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$requestFinishRecentsAnimation$1;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    invoke-static {p0}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->access$getRecentsAnimationFinishCallback$p(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;)Lum/a;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method
