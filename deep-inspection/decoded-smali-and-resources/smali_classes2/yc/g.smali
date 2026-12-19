.class public final Lyc/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;


# instance fields
.field public final e:I

.field public final h:I

.field public final i:Landroid/content/ComponentName;

.field public final j:Landroid/app/ActivityManager$TaskDescription;

.field public final k:Z

.field public final l:Landroid/graphics/drawable/Drawable;

.field public final m:I

.field public n:Lcom/honeyspace/sdk/source/entity/IconItem;

.field public o:I

.field public final p:Z

.field public q:Z

.field public r:Z


# direct methods
.method public constructor <init>(IILandroid/content/ComponentName;Landroid/app/ActivityManager$TaskDescription;ZLandroid/graphics/drawable/Drawable;IZI)V
    .locals 4

    and-int/lit8 v0, p9, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move p2, v1

    :cond_0
    and-int/lit8 v0, p9, 0x4

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    move-object p3, v2

    :cond_1
    and-int/lit8 v0, p9, 0x8

    if-eqz v0, :cond_2

    move-object p4, v2

    :cond_2
    and-int/lit8 v0, p9, 0x10

    if-eqz v0, :cond_3

    const/4 p5, 0x1

    :cond_3
    and-int/lit8 v0, p9, 0x20

    if-eqz v0, :cond_4

    move-object p6, v2

    :cond_4
    and-int/lit8 v0, p9, 0x40

    const/4 v3, -0x1

    if-eqz v0, :cond_5

    move p7, v3

    :cond_5
    and-int/lit16 v0, p9, 0x100

    if-eqz v0, :cond_6

    goto :goto_0

    :cond_6
    move v3, v1

    :goto_0
    and-int/lit16 p9, p9, 0x200

    if-eqz p9, :cond_7

    move p8, v1

    :cond_7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lyc/g;->e:I

    iput p2, p0, Lyc/g;->h:I

    iput-object p3, p0, Lyc/g;->i:Landroid/content/ComponentName;

    iput-object p4, p0, Lyc/g;->j:Landroid/app/ActivityManager$TaskDescription;

    iput-boolean p5, p0, Lyc/g;->k:Z

    iput-object p6, p0, Lyc/g;->l:Landroid/graphics/drawable/Drawable;

    iput p7, p0, Lyc/g;->m:I

    iput-object v2, p0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    iput v3, p0, Lyc/g;->o:I

    iput-boolean p8, p0, Lyc/g;->p:Z

    return-void
.end method


# virtual methods
.method public final a()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lyc/g;->i:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final b()Landroid/app/ActivityManager$TaskDescription;
    .locals 0

    iget-object p0, p0, Lyc/g;->j:Landroid/app/ActivityManager$TaskDescription;

    return-object p0
.end method

.method public final badgeCounts()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->badgeCounts(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)I

    move-result p0

    return p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lyc/g;->m:I

    return p0
.end method

.method public final d()Z
    .locals 0

    iget-boolean p0, p0, Lyc/g;->p:Z

    return p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Lyc/g;->e:I

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lyc/g;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lyc/g;

    iget v1, p1, Lyc/g;->e:I

    iget v3, p0, Lyc/g;->e:I

    if-eq v3, v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lyc/g;->h:I

    iget v3, p1, Lyc/g;->h:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lyc/g;->i:Landroid/content/ComponentName;

    iget-object v3, p1, Lyc/g;->i:Landroid/content/ComponentName;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lyc/g;->j:Landroid/app/ActivityManager$TaskDescription;

    iget-object v3, p1, Lyc/g;->j:Landroid/app/ActivityManager$TaskDescription;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-boolean v1, p0, Lyc/g;->k:Z

    iget-boolean v3, p1, Lyc/g;->k:Z

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lyc/g;->l:Landroid/graphics/drawable/Drawable;

    iget-object v3, p1, Lyc/g;->l:Landroid/graphics/drawable/Drawable;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lyc/g;->m:I

    iget v3, p1, Lyc/g;->m:I

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    iget-object v3, p1, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget v1, p0, Lyc/g;->o:I

    iget v3, p1, Lyc/g;->o:I

    if-eq v1, v3, :cond_a

    return v2

    :cond_a
    iget-boolean p0, p0, Lyc/g;->p:Z

    iget-boolean p1, p1, Lyc/g;->p:Z

    if-eq p0, p1, :cond_b

    return v2

    :cond_b
    return v0
.end method

.method public final f()I
    .locals 0

    iget p0, p0, Lyc/g;->h:I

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

.method public final getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 1

    iget-object p0, p0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const-string v0, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.BaseItem"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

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

.method public final hashCode()I
    .locals 5

    iget v0, p0, Lyc/g;->e:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lyc/g;->h:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    const/4 v1, 0x0

    iget-object v2, p0, Lyc/g;->i:Landroid/content/ComponentName;

    if-nez v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Landroid/content/ComponentName;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lyc/g;->j:Landroid/app/ActivityManager$TaskDescription;

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    const/4 v2, 0x1

    iget-boolean v3, p0, Lyc/g;->k:Z

    if-eqz v3, :cond_2

    move v3, v2

    :cond_2
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v3, p0, Lyc/g;->l:Landroid/graphics/drawable/Drawable;

    if-nez v3, :cond_3

    move v3, v1

    goto :goto_2

    :cond_3
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :goto_2
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget v3, p0, Lyc/g;->m:I

    const/16 v4, 0x1f

    invoke-static {v3, v0, v4}, Li4/e;->e(III)I

    move-result v0

    iget-object v3, p0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-nez v3, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_3
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lyc/g;->o:I

    const/16 v3, 0x1f

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget-boolean p0, p0, Lyc/g;->p:Z

    if-eqz p0, :cond_5

    goto :goto_4

    :cond_5
    move v2, p0

    :goto_4
    add-int/2addr v0, v2

    return v0
.end method

.method public final isAppListItem()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->isAppListItem(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p0

    return p0
.end method

.method public final isAppOverlayWindow()Z
    .locals 0

    iget-boolean p0, p0, Lyc/g;->q:Z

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

    const/4 p0, 0x1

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
    .locals 1

    iget-object p0, p0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    instance-of v0, p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->isMultiInstance()Z

    move-result p0

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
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

    iget-boolean p0, p0, Lyc/g;->r:Z

    return p0
.end method

.method public final isRunningTaskItem()Z
    .locals 0

    iget-boolean p0, p0, Lyc/g;->r:Z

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

.method public final toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    iget v1, p0, Lyc/g;->o:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "RunningTaskItem(taskId="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lyc/g;->e:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", userId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lyc/g;->h:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", componentName="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lyc/g;->i:Landroid/content/ComponentName;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", description="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lyc/g;->j:Landroid/app/ActivityManager$TaskDescription;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", resizable="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lyc/g;->k:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", icon="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lyc/g;->l:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", displayId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lyc/g;->m:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", appItem="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", rank="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", exclude="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lyc/g;->p:Z

    const-string v0, ")"

    invoke-static {v2, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
