.class public abstract Llf/i0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;
.implements Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;


# instance fields
.field public final e:Lmm/j;

.field public h:Z

.field public i:Z

.field public j:I

.field public k:I

.field public l:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lgf/a;

    const/4 v1, 0x5

    invoke-direct {v0, v1, p0}, Lgf/a;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Llf/i0;->e:Lmm/j;

    const/4 v0, 0x1

    iput v0, p0, Llf/i0;->j:I

    iput v0, p0, Llf/i0;->k:I

    return-void
.end method


# virtual methods
.method public final a()Llf/i0;
    .locals 3

    instance-of v0, p0, Llf/b0;

    if-eqz v0, :cond_0

    check-cast p0, Llf/b0;

    invoke-static {p0}, Llf/b0;->i(Llf/b0;)Llf/b0;

    move-result-object p0

    goto :goto_0

    :cond_0
    instance-of v0, p0, Llf/d0;

    if-eqz v0, :cond_1

    check-cast p0, Llf/d0;

    invoke-static {p0}, Llf/d0;->i(Llf/d0;)Llf/d0;

    move-result-object p0

    goto :goto_0

    :cond_1
    instance-of v0, p0, Llf/f0;

    if-eqz v0, :cond_2

    check-cast p0, Llf/f0;

    invoke-static {p0}, Llf/f0;->i(Llf/f0;)Llf/f0;

    move-result-object p0

    goto :goto_0

    :cond_2
    instance-of v0, p0, Llf/c0;

    if-eqz v0, :cond_3

    check-cast p0, Llf/c0;

    invoke-static {p0}, Llf/c0;->i(Llf/c0;)Llf/c0;

    move-result-object p0

    goto :goto_0

    :cond_3
    instance-of v0, p0, Llf/e0;

    if-eqz v0, :cond_4

    check-cast p0, Llf/e0;

    invoke-static {p0}, Llf/e0;->i(Llf/e0;)Llf/e0;

    move-result-object p0

    goto :goto_0

    :cond_4
    instance-of v0, p0, Llf/h0;

    const/16 v1, 0x3ff

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    check-cast p0, Llf/h0;

    invoke-static {p0, v2, v2, v1}, Llf/h0;->i(Llf/h0;III)Llf/h0;

    move-result-object p0

    goto :goto_0

    :cond_5
    instance-of v0, p0, Llf/g0;

    if-eqz v0, :cond_6

    check-cast p0, Llf/g0;

    invoke-static {p0, v2, v2, v1}, Llf/g0;->i(Llf/g0;III)Llf/g0;

    move-result-object p0

    :goto_0
    return-object p0

    :cond_6
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0
.end method

.method public b()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public badgeCounts()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->badgeCounts(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)I

    move-result p0

    return p0
.end method

.method public abstract c()I
.end method

.method public abstract d()I
.end method

.method public abstract e()I
.end method

.method public abstract f(I)V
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

.method public getId()I
    .locals 0

    iget-object p0, p0, Llf/i0;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public abstract getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;
.end method

.method public final getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    invoke-virtual {p0}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p0

    return-object p0
.end method

.method public getShortcutId()Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getShortcutId(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSpanX()I
    .locals 0

    iget p0, p0, Llf/i0;->j:I

    return p0
.end method

.method public getSpanY()I
    .locals 0

    iget p0, p0, Llf/i0;->k:I

    return p0
.end method

.method public getWidgetId()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getWidgetId(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)I

    move-result p0

    return p0
.end method

.method public getWidgetSpanX()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getWidgetSpanX(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)I

    move-result p0

    return p0
.end method

.method public getWidgetSpanY()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getWidgetSpanY(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)I

    move-result p0

    return p0
.end method

.method public abstract h(I)V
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

.method public isPairAppsItem()Z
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

.method public isStackedWidgetItem()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isStackedWidgetItem(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public isWidgetItem()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isWidgetItem(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public setLabel(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->setLabel(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Ljava/lang/String;)V

    return-void
.end method

.method public setSpanX(I)V
    .locals 0

    iput p1, p0, Llf/i0;->j:I

    return-void
.end method

.method public setSpanY(I)V
    .locals 0

    iput p1, p0, Llf/i0;->k:I

    return-void
.end method
