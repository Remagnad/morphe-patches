.class public final Lcom/honeyspace/common/ui/window/PanelWindow$panelWindowConfigCallback$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ComponentCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/ui/window/PanelWindow;-><init>(Landroid/content/Context;IIIZZLandroid/view/WindowManager$LayoutParams;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/common/ui/window/PanelWindow;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/ui/window/PanelWindow;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow$panelWindowConfigCallback$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "[CCH]DeskPanel receives config change in Component callback"

    const-string v1, "HoneySpacePanelWindow"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/PanelWindow$panelWindowConfigCallback$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    invoke-static {v0}, Lcom/honeyspace/common/ui/window/PanelWindow;->access$getConfigChecker$p(Lcom/honeyspace/common/ui/window/PanelWindow;)Lcom/honeyspace/common/utils/ConfigChecker;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/honeyspace/common/utils/ConfigChecker;->invoke(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "[CCH]DeskPanel send config change to handler function"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow$panelWindowConfigCallback$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/ui/window/PanelWindow;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_0
    return-void

    :cond_1
    const-string p0, "configChecker"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public onLowMemory()V
    .locals 0

    return-void
.end method
