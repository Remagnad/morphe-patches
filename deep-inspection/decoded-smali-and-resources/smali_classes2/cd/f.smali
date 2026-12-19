.class public final Lcd/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;
.implements Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;
.implements Lcom/honeyspace/sdk/source/entity/WidgetItem;


# instance fields
.field public final e:I

.field public final h:I

.field public final i:Ljava/lang/String;

.field public j:I

.field public k:I

.field public final l:Landroid/os/UserHandle;

.field public m:I

.field public final n:I

.field public o:Z

.field public final p:Lcd/f;


# direct methods
.method public constructor <init>(IILjava/lang/String;IILandroid/os/UserHandle;IIZI)V
    .locals 1

    and-int/lit16 v0, p10, 0x80

    if-eqz v0, :cond_0

    sget-object p8, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p8}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p8

    :cond_0
    and-int/lit16 p10, p10, 0x100

    if-eqz p10, :cond_1

    const/4 p9, 0x0

    :cond_1
    const-string p10, "component"

    invoke-static {p3, p10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p10, "user"

    invoke-static {p6, p10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcd/f;->e:I

    iput p2, p0, Lcd/f;->h:I

    iput-object p3, p0, Lcd/f;->i:Ljava/lang/String;

    iput p4, p0, Lcd/f;->j:I

    iput p5, p0, Lcd/f;->k:I

    iput-object p6, p0, Lcd/f;->l:Landroid/os/UserHandle;

    iput p7, p0, Lcd/f;->m:I

    iput p8, p0, Lcd/f;->n:I

    iput-boolean p9, p0, Lcd/f;->o:Z

    iput-object p0, p0, Lcd/f;->p:Lcd/f;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Lcd/f;->m:I

    return p0
.end method

.method public final badgeCounts()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->badgeCounts(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)I

    move-result p0

    return p0
.end method

.method public final equals(Ljava/lang/String;Landroid/os/UserHandle;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/WidgetItem$DefaultImpls;->equals(Lcom/honeyspace/sdk/source/entity/WidgetItem;Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0

    return p0
.end method

.method public final getAppWidgetId()I
    .locals 0

    iget p0, p0, Lcd/f;->h:I

    return p0
.end method

.method public final getCellX()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getCellX(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)I

    move-result p0

    return p0
.end method

.method public final getCellY()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getCellY(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)I

    move-result p0

    return p0
.end method

.method public final getComponent()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcd/f;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final getId()I
    .locals 0

    iget p0, p0, Lcd/f;->e:I

    return p0
.end method

.method public final getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Lcd/f;->p:Lcd/f;

    return-object p0
.end method

.method public final getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Lcd/f;->p:Lcd/f;

    return-object p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getLabel(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getRestored()I
    .locals 0

    iget p0, p0, Lcd/f;->n:I

    return p0
.end method

.method public final getShortcutId()Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getShortcutId(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getSpanX()I
    .locals 0

    iget p0, p0, Lcd/f;->j:I

    return p0
.end method

.method public final getSpanY()I
    .locals 0

    iget p0, p0, Lcd/f;->k:I

    return p0
.end method

.method public final getUser()Landroid/os/UserHandle;
    .locals 0

    iget-object p0, p0, Lcd/f;->l:Landroid/os/UserHandle;

    return-object p0
.end method

.method public final getWidgetId()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getWidgetId(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)I

    move-result p0

    return p0
.end method

.method public final getWidgetSpanX()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getWidgetSpanX(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)I

    move-result p0

    return p0
.end method

.method public final getWidgetSpanY()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getWidgetSpanY(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)I

    move-result p0

    return p0
.end method

.method public final isAppListItem()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isAppListItem(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isAppOverlayWindow()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isAppOverlayWindow(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isApplicationItem()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isApplicationItem(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isAppsButton()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isAppsButton(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isDeepShortcutItem()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isDeepShortcutItem(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isDockedTaskBarChild()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isDockedTaskBarChild(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isFolderItem()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isFolderItem(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isGameLauncherApp()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isGameLauncherApp(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isHiddenApp()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isHiddenApp(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isHotseatItem()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isHotseatItem(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isItemInFolder()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isItemInFolder(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isLocked()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isLocked(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isMainLauncherApp()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isMainLauncherApp(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isMultiInstanceSupported()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isMultiInstanceSupported(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isPairAppsItem()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isPairAppsItem(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isRunningTaskChild()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isRunningTaskChild(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isRunningTaskItem()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isRunningTaskItem(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isSearchAppItem()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isSearchAppItem(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isStackedWidgetItem()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isStackedWidgetItem(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isWidgetItem()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isWidgetItem(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final setLabel(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->setLabel(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Ljava/lang/String;)V

    return-void
.end method

.method public final setSpanX(I)V
    .locals 0

    iput p1, p0, Lcd/f;->j:I

    return-void
.end method

.method public final setSpanY(I)V
    .locals 0

    iput p1, p0, Lcd/f;->k:I

    return-void
.end method
