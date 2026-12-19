.class public final Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex$panelWindowConfigCallback$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ComponentCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Landroid/view/WindowManager;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex$panelWindowConfigCallback$1;->this$0:Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex$panelWindowConfigCallback$1;->this$0:Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;

    invoke-static {v0}, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->access$getConfigChecker$p(Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;)Lcom/honeyspace/common/utils/ConfigChecker;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "configChecker"

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Lcom/honeyspace/common/utils/ConfigChecker;->isNewDexModeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex$panelWindowConfigCallback$1;->this$0:Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;

    invoke-static {v0}, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->access$getConfigChecker$p(Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;)Lcom/honeyspace/common/utils/ConfigChecker;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/honeyspace/common/utils/ConfigChecker;->isDarkModeChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex$panelWindowConfigCallback$1;->this$0:Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;

    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->access$closePopup(Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;)V

    :cond_2
    return-void

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public onLowMemory()V
    .locals 0

    return-void
.end method
