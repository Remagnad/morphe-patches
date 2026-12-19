.class public abstract Lha/e;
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
.method public final a()Lha/e;
    .locals 26

    move-object/from16 v0, p0

    instance-of v1, v0, Lha/c;

    if-eqz v1, :cond_0

    new-instance v1, Lha/c;

    move-object v2, v0

    check-cast v2, Lha/c;

    iget-object v3, v2, Lha/c;->e:Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const v21, 0x1ffff

    const/16 v22, 0x0

    invoke-static/range {v3 .. v22}, Lcom/honeyspace/sdk/source/entity/AppItem;->copy$default(Lcom/honeyspace/sdk/source/entity/AppItem;ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/ArrayList;ZIILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lha/e;->d()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lha/e;->e()I

    move-result v0

    invoke-direct {v1, v2, v3, v0}, Lha/c;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;II)V

    goto :goto_0

    :cond_0
    new-instance v1, Lha/d;

    invoke-virtual/range {p0 .. p0}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, v2

    check-cast v4, Lcom/honeyspace/sdk/source/entity/FolderItem;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const v24, 0x7ffff

    const/16 v25, 0x0

    invoke-static/range {v4 .. v25}, Lcom/honeyspace/sdk/source/entity/FolderItem;->copy$default(Lcom/honeyspace/sdk/source/entity/FolderItem;ILandroidx/lifecycle/MutableLiveData;ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;ILjava/util/Map;Landroidx/lifecycle/MutableLiveData;Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lha/e;->d()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lha/e;->e()I

    move-result v0

    invoke-direct {v1, v2, v3, v0}, Lha/d;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;II)V

    :goto_0
    return-object v1
.end method

.method public abstract b()Z
.end method

.method public badgeCounts()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->badgeCounts(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)I

    move-result p0

    return p0
.end method

.method public abstract c()Lcom/honeyspace/sdk/source/entity/IconItem;
.end method

.method public abstract d()I
.end method

.method public abstract e()I
.end method

.method public abstract f()V
.end method

.method public abstract g(I)V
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

    invoke-virtual {p0}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    return-object p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getLabel(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getShortcutId()Ljava/lang/String;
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

.method public abstract h(I)V
.end method

.method public final isAppListItem()Z
    .locals 0

    const/4 p0, 0x1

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

.method public isFolderItem()Z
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

.method public isLocked()Z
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
