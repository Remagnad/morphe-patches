.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "UserPresentBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;


# direct methods
.method private constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)V

    return-void
.end method


# virtual methods
.method public getIntentFilter()Landroid/content/IntentFilter;
    .locals 1

    new-instance p0, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.USER_PRESENT"

    invoke-direct {p0, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "UserPresentBroadcastReceiver : action = "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Edge.TrayVisibilityController"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.USER_PRESENT"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    const/16 p2, 0xff

    const/4 v0, 0x1

    invoke-static {p1, v0, p2, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;IIZ)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    const/16 p2, 0x800

    const/4 v0, 0x0

    invoke-static {p1, p2, p2, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;IIZ)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    const-wide/16 v0, 0x12c

    invoke-static {p1, v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->k(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;J)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;->onKeyguardGone()V

    :cond_0
    return-void
.end method
