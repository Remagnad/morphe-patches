.class public abstract Lcb/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;
.implements Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lcb/n;
    .locals 3

    instance-of v0, p0, Lcb/j;

    const-string v1, "item"

    if-eqz v0, :cond_0

    check-cast p0, Lcb/j;

    iget v0, p0, Lcb/j;->h:I

    iget-boolean v2, p0, Lcb/j;->i:Z

    iget-object p0, p0, Lcb/j;->e:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcb/j;

    invoke-direct {v1, v0, p0, v2}, Lcb/j;-><init>(ILcom/honeyspace/sdk/source/entity/AppItem;Z)V

    goto :goto_0

    :cond_0
    instance-of v0, p0, Lcb/m;

    if-eqz v0, :cond_1

    check-cast p0, Lcb/m;

    iget v0, p0, Lcb/m;->h:I

    iget-boolean v2, p0, Lcb/m;->i:Z

    iget-object p0, p0, Lcb/m;->e:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcb/m;

    invoke-direct {v1, v0, p0, v2}, Lcb/m;-><init>(ILcom/honeyspace/sdk/source/entity/ShortcutItem;Z)V

    goto :goto_0

    :cond_1
    instance-of v0, p0, Lcb/k;

    if-eqz v0, :cond_2

    check-cast p0, Lcb/k;

    iget v0, p0, Lcb/k;->h:I

    iget-boolean v2, p0, Lcb/k;->i:Z

    iget-object p0, p0, Lcb/k;->e:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcb/k;

    invoke-direct {v1, v0, p0, v2}, Lcb/k;-><init>(ILcom/honeyspace/sdk/source/entity/ShortcutItem;Z)V

    goto :goto_0

    :cond_2
    instance-of v0, p0, Lcb/l;

    if-eqz v0, :cond_3

    check-cast p0, Lcb/l;

    iget v0, p0, Lcb/l;->h:I

    iget-boolean v2, p0, Lcb/l;->i:Z

    iget-object p0, p0, Lcb/l;->e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcb/l;

    invoke-direct {v1, p0, v0, v2}, Lcb/l;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;IZ)V

    :goto_0
    return-object v1

    :cond_3
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0
.end method

.method public abstract b()Ljava/lang/String;
.end method

.method public badgeCounts()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->badgeCounts(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)I

    move-result p0

    return p0
.end method

.method public abstract c()Landroid/content/ComponentName;
.end method

.method public abstract d()Lcom/honeyspace/sdk/source/entity/IconItem;
.end method

.method public abstract e()I
.end method

.method public abstract f()Lcom/honeyspace/sdk/database/field/ItemType;
.end method

.method public abstract g()Z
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

.method public final getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    invoke-virtual {p0}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    return-object p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getLabel(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getShortcutId()Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getShortcutId(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object p0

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

.method public abstract h(Z)V
.end method

.method public abstract i(I)V
.end method

.method public final isAppListItem()Z
    .locals 0

    invoke-virtual {p0}, Lcb/n;->g()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final isAppOverlayWindow()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isAppOverlayWindow(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public isApplicationItem()Z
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

.method public isDeepShortcutItem()Z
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
