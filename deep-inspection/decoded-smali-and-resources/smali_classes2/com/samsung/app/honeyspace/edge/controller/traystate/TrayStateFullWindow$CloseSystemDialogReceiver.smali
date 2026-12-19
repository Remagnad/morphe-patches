.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$CloseSystemDialogReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CloseSystemDialogReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;


# direct methods
.method private constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$CloseSystemDialogReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$CloseSystemDialogReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string p1, "reason"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "CloseSystemDialogReceiver: onReceive "

    const-string v0, "Edge.TrayStateFullWindow"

    invoke-static {p2, p1, v0}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$CloseSystemDialogReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->onCloseTray()Z

    return-void
.end method
