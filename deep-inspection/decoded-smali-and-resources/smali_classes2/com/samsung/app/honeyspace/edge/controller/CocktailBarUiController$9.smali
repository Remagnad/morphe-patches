.class Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$9;
.super Lhk/c;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->registerActiveAreaSetting()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-direct {p0, p2}, Lhk/c;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange()V
    .locals 2

    const-string v0, "Edge.CocktailBarUiController"

    const-string v1, "edgeAreaObserver : onChange"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lk9/c;->F(Landroid/content/Context;)I

    move-result v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->h(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setEdgeArea(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->initView()V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->h(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->requestUpdateVisible()V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/cocktailbar/CocktailBarManager;->getInstance(Landroid/content/Context;)Lcom/samsung/android/cocktailbar/CocktailBarManager;

    move-result-object v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    invoke-virtual {v1, v0}, Lcom/samsung/android/cocktailbar/CocktailBarManager;->updateCocktailBarPosition(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object p0

    invoke-virtual {p0}, Lwk/j;->e()V

    return-void
.end method
