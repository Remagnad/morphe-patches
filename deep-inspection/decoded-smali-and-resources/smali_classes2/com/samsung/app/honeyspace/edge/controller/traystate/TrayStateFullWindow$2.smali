.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ltk/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->checkUpdateAvailable()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$2;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelCheck()V
    .locals 0

    return-void
.end method

.method public onFinishCheck(Ljava/lang/Integer;Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " 0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.TrayStateFullWindow"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$2;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object p0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->h:Landroid/view/ViewGroup;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$2;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object p0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->h:Landroid/view/ViewGroup;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method
