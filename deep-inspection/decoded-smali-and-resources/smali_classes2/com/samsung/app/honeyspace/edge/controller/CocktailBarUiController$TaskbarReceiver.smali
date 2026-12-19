.class Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TaskbarReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;


# direct methods
.method private constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "com.samsung.android.launcher.TASKBAR_PERFORMED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "onReceive: action = "

    const-string v0, "Edge.CocktailBarUiController"

    invoke-static {p2, p1, v0}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->h(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    :cond_0
    return-void
.end method
