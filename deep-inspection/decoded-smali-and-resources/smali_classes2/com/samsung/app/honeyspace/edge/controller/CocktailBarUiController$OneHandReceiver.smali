.class Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "OneHandReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;


# direct methods
.method private constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    const-string p1, "com.samsung.android.app.cocktailbarservice.OPEN_EDGE_PANEL"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->c(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    move-result-object p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->isExpandableTray()Z

    move-result p0

    const/4 p2, 0x1

    const/4 v0, -0x1

    invoke-virtual {p1, v0, p0, p2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;->sendShowCocktail(IZI)V

    :cond_0
    return-void
.end method
