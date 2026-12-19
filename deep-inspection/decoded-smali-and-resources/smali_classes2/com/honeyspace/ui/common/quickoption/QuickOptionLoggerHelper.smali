.class public final Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper$WhenMappings;
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;

    const-string v0, "QuickOptionLoggerHelper"

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->tag:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getEventId(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;
    .locals 0

    const-string p0, "<this>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isWidgetItem()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "1009"

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isFolderItem()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "1008"

    goto :goto_0

    :cond_1
    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isDeepShortcutItem()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "1081"

    goto :goto_0

    :cond_2
    const-string p0, "1007"

    :goto_0
    return-object p0
.end method

.method public final getEventIdForGlobalOption(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;
    .locals 0

    const-string p0, "<this>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isWidgetItem()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "1019"

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isFolderItem()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "1018"

    goto :goto_0

    :cond_1
    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isDeepShortcutItem()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "1082"

    goto :goto_0

    :cond_2
    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isStackedWidgetItem()Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "102A"

    goto :goto_0

    :cond_3
    const-string p0, "1017"

    :goto_0
    return-object p0
.end method

.method public final getScreenId(Lcom/honeyspace/ui/common/entity/HoneyPot;)Ljava/lang/String;
    .locals 1

    const-string p0, "honeyPot"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 p0, 0x2

    if-eq p1, p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    const-string p0, "201"

    goto :goto_0

    :cond_1
    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOpenFolderMode()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "301"

    goto :goto_0

    :cond_2
    const-string p0, "101"

    :goto_0
    return-object p0
.end method

.method public final getScreenIdForQuickOptions(Lcom/honeyspace/ui/common/entity/HoneyPot;)Ljava/lang/String;
    .locals 1

    const-string p0, "honeyPot"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOpenFolderMode()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "402"

    goto :goto_0

    :cond_1
    const-string p0, "202"

    goto :goto_0

    :cond_2
    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOpenFolderMode()Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "302"

    goto :goto_0

    :cond_3
    const-string p0, "102"

    :goto_0
    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->tag:Ljava/lang/String;

    return-object p0
.end method
