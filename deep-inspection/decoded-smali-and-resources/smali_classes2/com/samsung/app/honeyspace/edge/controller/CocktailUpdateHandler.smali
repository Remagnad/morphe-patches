.class public Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;
.super Landroid/os/Handler;
.source "SourceFile"


# static fields
.field private static final SHOW_COCKTAIL_EXPANDABLE_TRAY_DELAY_MS:I = 0xa

.field private static final TAG:Ljava/lang/String; = "Edge.CocktailUpdateHandler"


# instance fields
.field private final mController:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;",
            ">;"
        }
    .end annotation
.end field

.field private final mPanelManager:Lwk/i;


# direct methods
.method public constructor <init>(Landroid/os/Looper;Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Lwk/i;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;->mController:Ljava/lang/ref/WeakReference;

    iput-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;->mPanelManager:Lwk/i;

    return-void
.end method

.method private showPanel(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/os/Message;)V
    .locals 2

    iget v0, p2, Landroid/os/Message;->arg1:I

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->isExpandableTray()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;->mPanelManager:Lwk/i;

    if-eqz p0, :cond_1

    invoke-virtual {p0, v0}, Lwk/i;->x(I)V

    :cond_1
    iget p0, p2, Landroid/os/Message;->arg1:I

    const/4 p2, 0x1

    if-ne p0, p2, :cond_3

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->expandTray()V

    goto :goto_0

    :cond_2
    const-string p0, "Edge.CocktailUpdateHandler"

    const-string p1, "CocktailUpdateHandler - invalid show panel message"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method private updateCocktail(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/os/Message;)V
    .locals 0

    iget-object p0, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of p2, p0, Lcom/samsung/android/cocktailbar/Cocktail;

    if-eqz p2, :cond_0

    check-cast p0, Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {p1, p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->handleUpdateCocktail(Lcom/samsung/android/cocktailbar/Cocktail;)V

    goto :goto_0

    :cond_0
    const-string p0, "Edge.CocktailUpdateHandler"

    const-string p1, "CocktailUpdateHandler - invalid message"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public dispatchMessage(Landroid/os/Message;)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;->mController:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->isMainWindowCreated()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "Edge.CocktailUpdateHandler"

    const-string p1, "CocktailUpdateHandler: Window not created yet"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    iget v1, p1, Landroid/os/Message;->what:I

    const/high16 v2, -0x80000000

    if-ne v1, v2, :cond_2

    invoke-direct {p0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;->showPanel(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/os/Message;)V

    goto :goto_0

    :cond_2
    invoke-direct {p0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;->updateCocktail(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/os/Message;)V

    :goto_0
    invoke-super {p0, p1}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    return-void
.end method

.method public sendShowCocktail(IZI)V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onShowCocktail: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.CocktailUpdateHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 v0, -0x80000000

    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    iput p3, v2, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p3

    if-eqz p3, :cond_0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v3, "onShowCocktail: remove message already in queue"

    invoke-direct {p3, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    if-eqz p2, :cond_1

    const-wide/16 p1, 0xa

    goto :goto_0

    :cond_1
    const-wide/16 p1, 0x12c

    :goto_0
    invoke-virtual {p0, v2, p1, p2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public sendUpdateCocktail(Lcom/samsung/android/cocktailbar/Cocktail;I)V
    .locals 2

    invoke-virtual {p0, p2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailInfo()Lcom/samsung/android/cocktailbar/CocktailInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/CocktailInfo;->getContentView()Landroid/widget/RemoteViews;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0, p2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "onUpdateCocktail: remove message already in queue - "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "Edge.CocktailUpdateHandler"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p2}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
