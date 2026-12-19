.class Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->animCollapseWindow(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

.field final synthetic val$collapsePosition:I


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;I)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    iput p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState$1;->val$collapsePosition:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->g(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState$1;->val$collapsePosition:I

    int-to-float v0, v0

    invoke-static {p1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->i(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;F)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    iget-object p1, p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->requestTrayState(I)V

    :cond_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->f(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;)V

    return-void
.end method
