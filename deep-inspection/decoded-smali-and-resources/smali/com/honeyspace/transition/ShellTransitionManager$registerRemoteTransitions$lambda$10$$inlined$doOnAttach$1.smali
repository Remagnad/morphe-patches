.class public final Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$lambda$10$$inlined$doOnAttach$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/ShellTransitionManager;->registerRemoteTransitions(Landroid/app/Activity;Lcom/honeyspace/sdk/transition/ShellTransition$Type;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $_decor$inlined:Landroid/view/View;

.field final synthetic $this_doOnAttach:Landroid/view/View;

.field final synthetic this$0:Lcom/honeyspace/transition/ShellTransitionManager;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/honeyspace/transition/ShellTransitionManager;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$lambda$10$$inlined$doOnAttach$1;->$this_doOnAttach:Landroid/view/View;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$lambda$10$$inlined$doOnAttach$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$lambda$10$$inlined$doOnAttach$1;->$_decor$inlined:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$lambda$10$$inlined$doOnAttach$1;->$this_doOnAttach:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$lambda$10$$inlined$doOnAttach$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {p1}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getWallpaperAnimator$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lcom/honeyspace/transition/anim/WallpaperAnimator;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$lambda$10$$inlined$doOnAttach$1;->$_decor$inlined:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->setToken(Landroid/os/IBinder;)V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
