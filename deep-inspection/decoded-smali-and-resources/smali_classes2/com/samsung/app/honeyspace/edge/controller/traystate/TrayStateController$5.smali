.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$5;
.super Lhk/c;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->initSettingValue()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$5;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-direct {p0, p2}, Lhk/c;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$5;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lk9/c;->G(Landroid/content/Context;)I

    move-result v0

    const-string v1, "showScreenObserver: "

    const-string v2, "Edge.TrayStateController"

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$5;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->v(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)I

    move-result v1

    if-ne v1, v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$5;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->G(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$5;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$5;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lk9/c;->G(Landroid/content/Context;)I

    move-result v0

    if-eq v0, v2, :cond_1

    move v1, v2

    :cond_1
    invoke-static {p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->P(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Z)V

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$5;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lk9/c;->G(Landroid/content/Context;)I

    move-result v0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    move v1, v2

    :cond_3
    invoke-static {p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->P(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Z)V

    :goto_0
    return-void
.end method
