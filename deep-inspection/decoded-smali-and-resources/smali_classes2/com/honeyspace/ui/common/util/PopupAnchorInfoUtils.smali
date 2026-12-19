.class public final Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;

    const-string v0, "PopupAnchorInfoUtils"

    sput-object v0, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->tag:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic getComponentName$default(Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;ZILjava/lang/Object;)Landroid/content/ComponentName;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->getComponentName(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Z)Landroid/content/ComponentName;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getUserHandle$default(Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;ZILjava/lang/Object;)Landroid/os/UserHandle;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->getUserHandle(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Z)Landroid/os/UserHandle;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final getComponentName(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Z)Landroid/content/ComponentName;
    .locals 2

    const-string p0, "itemInfo"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p0

    instance-of v0, p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v0, :cond_0

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    goto/16 :goto_0

    :cond_0
    instance-of v0, p0, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    const-string v1, ""

    if-eqz v0, :cond_1

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.WidgetItem"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getComponent()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object p0

    if-nez p0, :cond_5

    new-instance p0, Landroid/content/ComponentName;

    invoke-direct {p0, v1, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    instance-of v0, p0, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem;

    if-eqz v0, :cond_2

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.StackedWidgetItem"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem;->getComponent()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object p0

    if-nez p0, :cond_5

    new-instance p0, Landroid/content/ComponentName;

    invoke-direct {p0, v1, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz p0, :cond_4

    const-string p0, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.ShortcutItem"

    if-eqz p2, :cond_3

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    invoke-static {p1, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getExtraComponentName()Landroid/content/ComponentName;

    move-result-object p0

    if-nez p0, :cond_5

    new-instance p0, Landroid/content/ComponentName;

    invoke-direct {p0, v1, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    invoke-static {p1, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p0

    if-nez p0, :cond_5

    new-instance p0, Landroid/content/ComponentName;

    invoke-direct {p0, v1, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    new-instance p0, Landroid/content/ComponentName;

    invoke-direct {p0, v1, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_0
    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getUserHandle(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Z)Landroid/os/UserHandle;
    .locals 0

    const-string p0, "itemInfo"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p0

    instance-of p1, p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    goto :goto_0

    :cond_0
    instance-of p1, p0, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    if-eqz p1, :cond_1

    check-cast p0, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    goto :goto_0

    :cond_1
    instance-of p1, p0, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz p1, :cond_3

    check-cast p0, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz p2, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getExtraUser()Landroid/os/UserHandle;

    move-result-object p0

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    goto :goto_0

    :cond_3
    sget-object p0, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object p0

    :goto_0
    return-object p0
.end method
