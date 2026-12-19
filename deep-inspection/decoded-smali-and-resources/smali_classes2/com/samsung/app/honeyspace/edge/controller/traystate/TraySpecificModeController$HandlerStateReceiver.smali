.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "HandlerStateReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;


# direct methods
.method private constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)V

    return-void
.end method

.method private handleAction(Landroid/content/Intent;)V
    .locals 3

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "HandlerStateReceiver : action = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Edge.TraySpecificModeController"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "com.sec.android.launcher.action.EDGE_HANDLE_STATE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "isShow"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    const-string v0, "HandlerStateReceiver : isShow = "

    invoke-static {v0, p1, v2}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    xor-int/lit8 p1, p1, 0x1

    const/16 v1, 0x100

    invoke-static {v0, v1, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->b(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;

    move-result-object p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I

    move-result p0

    invoke-interface {p1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;->onModeChanged(I)V

    :cond_1
    return-void
.end method


# virtual methods
.method public getIntentFilter()Landroid/content/IntentFilter;
    .locals 1

    new-instance p0, Landroid/content/IntentFilter;

    invoke-direct {p0}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "com.sec.android.launcher.action.EDGE_HANDLE_STATE"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object p0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    invoke-direct {p0, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;->handleAction(Landroid/content/Intent;)V

    return-void
.end method
