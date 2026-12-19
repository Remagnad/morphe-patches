.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$3;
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

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$3;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-direct {p0, p2}, Lhk/c;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$3;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lk9/c;->M(Landroid/content/Context;)F

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sizeObserver: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Edge.TrayStateController"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$3;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->t(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)F

    move-result v1

    cmpl-float v1, v1, v0

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$3;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhi/a;->i1(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$3;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->E(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;F)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$3;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->z(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    move-result-object v0

    instance-of v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$3;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->z(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->onUpdateVisible()V

    :cond_1
    return-void
.end method
