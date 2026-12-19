.class public final Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar$panelWindowConfigCallback$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ComponentCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Landroid/view/View;Landroid/view/WindowManager;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar$panelWindowConfigCallback$1;->this$0:Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar$panelWindowConfigCallback$1;->this$0:Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;

    invoke-static {v0}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->access$getConfigChecker$p(Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;)Lcom/honeyspace/common/utils/ConfigChecker;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/honeyspace/common/utils/ConfigChecker;->isDarkModeChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar$panelWindowConfigCallback$1;->this$0:Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;

    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->access$closePopup(Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;)V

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
