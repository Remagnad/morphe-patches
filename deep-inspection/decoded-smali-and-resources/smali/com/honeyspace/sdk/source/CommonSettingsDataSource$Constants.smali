.class public final Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Constants"
.end annotation


# static fields
.field private static final DISCOVER_STATUS_SETTING:Ljava/lang/String; = "discover_status_setting"

.field public static final INSTANCE:Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;

.field public static final KEY_ADD_ICON_TO_HOME:Ljava/lang/String; = "pref_add_icon_to_home"

.field public static final KEY_APP_ICON_BADGES:Ljava/lang/String; = "pref_app_icon_badges"

.field public static final KEY_COVER_MAIN_SYNC:Ljava/lang/String; = "pref_cover_main_sync"

.field public static final KEY_COVER_MAIN_SYNC_TIME:Ljava/lang/String; = "cover_main_sync_time"

.field public static final KEY_DISCOVER_ENABLED:Ljava/lang/String; = "pref_discover_enabled"

.field private static final KEY_DISCOVER_STATUS_SETTING:Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final KEY_GLOBAL_SETTING_PORTRAIT_MODE:Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final KEY_LOCK_SCREEN_LAYOUT:Ljava/lang/String; = "pref_lock_screen_layout"

.field public static final KEY_MEDIA_PAGE:Ljava/lang/String; = "pref_media_page_enabled"

.field public static final KEY_MEDIA_PAGE_PACKAGE:Ljava/lang/String; = "pref_media_page_package"

.field public static final KEY_NOTIFICATION_PANEL_SETTING:Ljava/lang/String; = "pref_notification_panel_setting"

.field public static final KEY_QUICK_ACCESS_FINDER:Ljava/lang/String; = "pref_quick_access_finder_setting"

.field public static final KEY_SUPPORT_LANDSCAPE_MODE:Ljava/lang/String; = "pref_support_landscape_mode"

.field private static final PORTRAIT_MODE_ONLY:Ljava/lang/String; = "sehome_portrait_mode_only"


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->INSTANCE:Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;

    new-instance v1, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    sget-object v2, Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;->GLOBAL:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    sget-object v3, Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;->INT:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->getRotateDefaultValue()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "sehome_portrait_mode_only"

    invoke-direct {v1, v2, v5, v3, v4}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    sput-object v1, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->KEY_GLOBAL_SETTING_PORTRAIT_MODE:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    new-instance v1, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    sget-object v2, Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;->SYSTEM:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->getDiscoverDefaultValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v4, "discover_status_setting"

    invoke-direct {v1, v2, v4, v3, v0}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    sput-object v1, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->KEY_DISCOVER_STATUS_SETTING:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final getDiscoverDefaultValue()I
    .locals 2

    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object p0

    const-string v0, "CscFeature_Common_ConfigYuva"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lcom/samsung/android/feature/SemCscFeature;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "getInstance().getString\n\u2026e_Common_ConfigYuva\", \"\")"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "discover"

    invoke-static {p0, v0}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method private final getRotateDefaultValue()I
    .locals 1

    const-string p0, "ro.build.characteristics"

    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "get(\"ro.build.characteristics\")"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tablet"

    invoke-static {p0, v0}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method


# virtual methods
.method public final getKEY_DISCOVER_STATUS_SETTING()Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->KEY_DISCOVER_STATUS_SETTING:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-object p0
.end method

.method public final getKEY_GLOBAL_SETTING_PORTRAIT_MODE()Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->KEY_GLOBAL_SETTING_PORTRAIT_MODE:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-object p0
.end method
