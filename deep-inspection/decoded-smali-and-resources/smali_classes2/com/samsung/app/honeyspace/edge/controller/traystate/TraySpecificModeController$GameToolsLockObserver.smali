.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "GameToolsLockObserver"
.end annotation


# static fields
.field private static final NAME:Ljava/lang/String; = "game_edgescreen_touch_lock"


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method private isEnabled()Z
    .locals 2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "game_edgescreen_touch_lock"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    move v1, v0

    :cond_0
    return v1
.end method


# virtual methods
.method public finish()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method public observer()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "game_edgescreen_touch_lock"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    const/16 v1, 0x1000

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;->isEnabled()Z

    move-result p0

    invoke-static {v0, v1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    return-void
.end method

.method public onChange(Z)V
    .locals 2

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    const/16 v0, 0x1000

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;->isEnabled()Z

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->b(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;

    move-result-object p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I

    move-result p0

    invoke-interface {p1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;->onModeChanged(I)V

    return-void
.end method
