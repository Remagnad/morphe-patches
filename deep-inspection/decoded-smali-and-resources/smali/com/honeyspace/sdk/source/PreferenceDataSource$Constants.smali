.class public final Lcom/honeyspace/sdk/source/PreferenceDataSource$Constants;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/PreferenceDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Constants"
.end annotation


# static fields
.field public static final GRID_REGEX:Ljava/lang/String; = "X"

.field public static final INSTANCE:Lcom/honeyspace/sdk/source/PreferenceDataSource$Constants;

.field public static final KEY_APPLIST_CELLX:Ljava/lang/String; = "Apps.CellX"

.field public static final KEY_APPLIST_CELLY:Ljava/lang/String; = "Apps.CellY"

.field public static final KEY_APPLIST_VIEW_TYPE:Ljava/lang/String; = "AppsStage.ViewType"

.field public static final KEY_APPS_BUTTON_SETTING:Ljava/lang/String; = "pref_apps_button_setting"

.field public static final KEY_DEFAULT_COVER_HOME_PAGE:Ljava/lang/String; = "pref_default_cover_home_page"

.field public static final KEY_DEFAULT_HOME_PAGE:Ljava/lang/String; = "pref_default_home_page"

.field public static final KEY_FOLDER_GRID:Ljava/lang/String; = "Folder.Grid"

.field public static final KEY_FRONT_GOOGLE_SEARCH_WIDGET_ENTER_COUNT_SA:Ljava/lang/String; = "enter_front_gsw_count"

.field public static final KEY_GOOGLE_SEARCH_WIDGET_ENTER_COUNT_SA:Ljava/lang/String; = "enter_gsw_count"

.field public static final KEY_SUGGESTED_APPS:Ljava/lang/String; = "pref_overview_recommended_apps"

.field public static final KEY_WORKSPACE_CELLX:Ljava/lang/String; = "Workspace.CellX"

.field public static final KEY_WORKSPACE_CELLY:Ljava/lang/String; = "Workspace.CellY"

.field public static final KEY_WORKSPACE_HOTSEAT_COUNT:Ljava/lang/String; = "Workspace.Hotseat.Count"

.field public static final LEGACY_SHARD_PREFS:Ljava/lang/String; = "com.sec.android.app.launcher.prefs"

.field public static final PREFIX_FRONT:Ljava/lang/String; = "front_"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/source/PreferenceDataSource$Constants;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource$Constants;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/PreferenceDataSource$Constants;->INSTANCE:Lcom/honeyspace/sdk/source/PreferenceDataSource$Constants;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
