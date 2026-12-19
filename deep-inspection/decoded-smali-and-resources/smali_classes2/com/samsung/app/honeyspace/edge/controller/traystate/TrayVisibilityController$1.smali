.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$1;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 2

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "edge_handle_visible_when_should_invisible"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    move v1, v0

    :cond_0
    const-string p1, "HandleVisibleObserver: onChange() "

    const-string v0, "Edge.TrayVisibilityController"

    invoke-static {p1, v1, v0}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {p1, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->i(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;Z)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    return-void
.end method
