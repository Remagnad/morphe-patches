.class public final Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;

.field private static final VIEW_EXPANDED:Ljava/lang/String; = "expanded"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;

    invoke-direct {v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;-><init>()V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;->INSTANCE:Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final isImageSupported(I)Z
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static final isMelonFirstSearchInHoneyBoard(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "plugin_honeyboard_info"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "is_first_search_melon"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final getPluginHoneyBoardTheme(I)I
    .locals 0

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1

    const/4 p0, 0x4

    if-eq p1, p0, :cond_0

    const/4 p0, 0x5

    if-eq p1, p0, :cond_0

    const/4 p0, 0x7

    if-eq p1, p0, :cond_0

    const/16 p0, 0x8

    if-eq p1, p0, :cond_0

    const p0, 0x7f1401c8

    goto :goto_0

    :cond_0
    const p0, 0x7f1401c9

    goto :goto_0

    :cond_1
    const p0, 0x7f1401ca

    :goto_0
    return p0
.end method

.method public final isFloatingMode(I)Z
    .locals 0

    const/4 p0, 0x2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isOpenTheme(I)Z
    .locals 0

    const/4 p0, 0x1

    if-ne p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isViewExpanded(Ljava/lang/String;)Z
    .locals 1

    const-string p0, "expanded"

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public final makeTokenId()J
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const p0, 0x186a0

    int-to-long v2, p0

    rem-long/2addr v0, v2

    return-wide v0
.end method
