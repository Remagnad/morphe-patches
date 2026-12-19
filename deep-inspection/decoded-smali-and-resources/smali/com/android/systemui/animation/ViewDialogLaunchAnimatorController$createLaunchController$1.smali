.class public final Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/animation/LaunchAnimator$Controller;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;->createLaunchController()Lcom/android/systemui/animation/LaunchAnimator$Controller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field private final synthetic $$delegate_0:Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;

.field final synthetic $delegate:Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;

.field final synthetic this$0:Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;


# direct methods
.method public constructor <init>(Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->$delegate:Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;

    iput-object p2, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->this$0:Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->$$delegate_0:Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;

    return-void
.end method


# virtual methods
.method public createAnimatorState()Lcom/android/systemui/animation/LaunchAnimator$State;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->$$delegate_0:Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;

    invoke-virtual {p0}, Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;->createAnimatorState()Lcom/android/systemui/animation/LaunchAnimator$State;

    move-result-object p0

    return-object p0
.end method

.method public getLaunchContainer()Landroid/view/ViewGroup;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->$$delegate_0:Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;

    invoke-virtual {p0}, Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;->getLaunchContainer()Landroid/view/ViewGroup;

    move-result-object p0

    return-object p0
.end method

.method public getOpeningWindowSyncView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->$$delegate_0:Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;

    invoke-interface {p0}, Lcom/android/systemui/animation/LaunchAnimator$Controller;->getOpeningWindowSyncView()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public onLaunchAnimationEnd(Z)V
    .locals 2

    iget-object v0, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->$delegate:Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;

    invoke-virtual {v0, p1}, Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;->onLaunchAnimationEnd(Z)V

    iget-object p1, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->this$0:Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;

    invoke-static {p1}, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;->access$getSource$p(Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;)Landroid/view/View;

    move-result-object p1

    instance-of p1, p1, Lcom/android/systemui/animation/LaunchableView;

    const/4 v0, 0x4

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->this$0:Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;

    invoke-static {p1}, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;->access$getSource$p(Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/animation/LaunchableView;

    const/4 v1, 0x1

    invoke-interface {p1, v1}, Lcom/android/systemui/animation/LaunchableView;->setShouldBlockVisibilityChanges(Z)V

    iget-object p0, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->this$0:Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;

    invoke-static {p0}, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;->access$getSource$p(Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTransitionVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->this$0:Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;

    invoke-static {p0}, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;->access$getSource$p(Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public onLaunchAnimationProgress(Lcom/android/systemui/animation/LaunchAnimator$State;FF)V
    .locals 1

    const-string v0, "state"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->$$delegate_0:Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;->onLaunchAnimationProgress(Lcom/android/systemui/animation/LaunchAnimator$State;FF)V

    return-void
.end method

.method public onLaunchAnimationStart(Z)V
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->this$0:Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;

    invoke-static {v0}, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;->access$getSource$p(Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Landroid/view/GhostView;->removeGhost(Landroid/view/View;)V

    iget-object p0, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->$delegate:Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;

    invoke-virtual {p0, p1}, Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;->onLaunchAnimationStart(Z)V

    return-void
.end method

.method public setLaunchContainer(Landroid/view/ViewGroup;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/systemui/animation/ViewDialogLaunchAnimatorController$createLaunchController$1;->$$delegate_0:Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;

    invoke-virtual {p0, p1}, Lcom/android/systemui/animation/GhostedViewLaunchAnimatorController;->setLaunchContainer(Landroid/view/ViewGroup;)V

    return-void
.end method
