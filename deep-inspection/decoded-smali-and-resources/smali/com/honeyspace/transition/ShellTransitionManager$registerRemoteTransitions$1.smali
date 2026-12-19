.class public final Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/DefaultLifecycleObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/ShellTransitionManager;->registerRemoteTransitions(Landroid/app/Activity;Lcom/honeyspace/sdk/transition/ShellTransition$Type;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/transition/ShellTransitionManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResume(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$myHomeResumed(Lcom/honeyspace/transition/ShellTransitionManager;)V

    return-void
.end method

.method public onStop(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {p1}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getWallpaperAnimator$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lcom/honeyspace/transition/anim/WallpaperAnimator;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->end()V

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getContentsAnimator$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lcom/honeyspace/transition/anim/ContentsAnimator;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/ContentsAnimator;->end()V

    return-void
.end method
