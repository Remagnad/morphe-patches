.class public final Lcom/honeyspace/ui/common/quickoption/FolderUnlock$Companion$FOLDER_UNLOCK$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/quickoption/FolderUnlock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getOption(Landroid/content/Context;Landroid/view/View;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;)Lcom/honeyspace/ui/common/quickoption/GlobalOption;
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "itemInfo"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "honeyPot"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "honeySharedData"

    invoke-static {p5, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "scope"

    invoke-static {p6, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/quickoption/FolderUnlock;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p3, p4, p2}, Lcom/honeyspace/ui/common/quickoption/FolderUnlock;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlin/jvm/internal/f;)V

    return-object p0
.end method

.method public isSupported(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/common/di/HoneySpaceInfo;)Z
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "itemInfo"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "disableCandidateAppCache"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isFolderItem()Z

    move-result p0

    const/4 p3, 0x0

    if-eqz p0, :cond_3

    sget-object p0, Lcom/honeyspace/ui/common/folderlock/FolderLockUtil;->INSTANCE:Lcom/honeyspace/ui/common/folderlock/FolderLockUtil;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/folderlock/FolderLockUtil;->isEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-interface {p2}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isLocked()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {p2}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isAppListItem()Z

    move-result p0

    const/4 p1, 0x1

    if-nez p0, :cond_2

    if-eqz p4, :cond_1

    invoke-virtual {p4}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result p0

    if-ne p0, p1, :cond_1

    move p0, p1

    goto :goto_0

    :cond_1
    move p0, p3

    :goto_0
    if-eqz p0, :cond_3

    :cond_2
    move p3, p1

    :cond_3
    :goto_1
    return p3
.end method
