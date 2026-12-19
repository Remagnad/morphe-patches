.class public final Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants$Gallery;,
        Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants$Melon;
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants;

.field public static final PREF_KEY_IS_FIRST_SEARCH_MELON:Ljava/lang/String; = "is_first_search_melon"

.field public static final PREF_PLUGIN_HONEYBOARD_INFO:Ljava/lang/String; = "plugin_honeyboard_info"

.field public static final STATUS_LOADING:I = 0x0

.field public static final STATUS_NOTI:I = 0x3

.field public static final STATUS_NO_RESULTS:I = 0x1

.field public static final STATUS_RESULTS:I = 0x2


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants;

    invoke-direct {v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants;-><init>()V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants;->INSTANCE:Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardConstants;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
