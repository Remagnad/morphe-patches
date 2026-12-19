.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private setTrayState(I)V
    .locals 2

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->p(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->requestTrayState(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public applySecurityPanel(Z)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->C(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Z)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->applySecurityPanelView()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->I(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V

    sput-boolean p1, Luh/a;->l:Z

    return-void
.end method

.method public onKeyguardGone()V
    .locals 0

    return-void
.end method

.method public onNotifyUpdateTray()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->w(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->z(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->z(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->resetAnim()V

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->w(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isTrayVisible()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result v0

    const-string v2, "onNotifyUpdateTray: state="

    const-string v3, "Edge.TrayStateController"

    invoke-static {v2, v0, v3}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    if-eq v0, v1, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->setTrayState(I)V

    goto :goto_0

    :cond_3
    invoke-direct {p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->setTrayState(I)V

    :goto_0
    return-void
.end method

.method public onTrayVisible()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->z(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    move-result-object v0

    instance-of v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->z(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->animCollapseWindow()V

    :cond_0
    return-void
.end method
