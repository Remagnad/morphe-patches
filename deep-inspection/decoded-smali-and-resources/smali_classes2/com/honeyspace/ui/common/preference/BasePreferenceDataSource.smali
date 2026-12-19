.class public abstract Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/PreferenceDataSource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$Companion;
    }
.end annotation


# static fields
.field static final synthetic $$delegatedProperties:[Lbn/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lbn/o;"
        }
    .end annotation
.end field

.field private static final APPLIST_CELLX:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final APPLIST_CELLY:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final APPLIST_VIEW_TYPE:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final APPS_BUTTON_SETTING:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field public static final Companion:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$Companion;

.field private static final DEFAULT_COVER_HOME_PAGE:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final DEFAULT_HOME_PAGE:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final FOLDER_GRID:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final FOLDER_ICON_GRID:I = 0x3

.field private static final FRONT_APPLIST_CELLX:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final FRONT_APPLIST_CELLY:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final FRONT_FOLDER_GRID:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final FRONT_WORKSPACE_CELLX:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final FRONT_WORKSPACE_CELLY:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final FRONT_WORKSPACE_HOTSEAT_COUNT:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final HOME_UP_DISABLE_WIDGET_RESIZE:Ljava/lang/String; = "disableWidgetResize"

.field public static final INVALID:I = -0x1

.field public static final LEGACY_FILE_NAME:Ljava/lang/String; = "com.sec.android.app.launcher.prefs"

.field private static final LEGACY_KEY_FOLDER_GRID:Ljava/lang/String; = "pref_folder_grid"

.field private static final LEGACY_KEY_FRONT_FOLDER_GRID:Ljava/lang/String; = "pref_folder_grid_front"

.field private static final MIN_GRID:I = 0x3

.field public static final PREFIX_FRONT:Ljava/lang/String; = "front_"

.field private static final WORKSPACE_CELLX:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final WORKSPACE_CELLY:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final WORKSPACE_HOTSEAT_COUNT:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field


# instance fields
.field private final _applistCellX:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _applistCellXForCover:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _applistCellY:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _applistCellYForCover:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _applistSortType:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final _appsButton:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _defaultCoverHomePage:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _defaultHomePage:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _folderGrid:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private final _folderGridForCover:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private final _hotseatCount:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _hotseatCountForCover:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _workspaceCellX:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _workspaceCellXForCover:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _workspaceCellY:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _workspaceCellYForCover:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final applistCellX:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final applistCellXForCover:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final applistCellY:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final applistCellYForCover:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final applistSortType:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final appsButton:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final dataStore$delegate:Lxm/c;

.field private final defaultApplistCellX:I

.field private final defaultApplistCellY:I

.field private final defaultApplistFrontCellX:I

.field private final defaultApplistFrontCellY:I

.field private final defaultAppsButtonEnabled:Z

.field private final defaultCoverHomePage:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final defaultFolderCellX:I

.field private final defaultFolderCellY:I

.field private final defaultHomePage:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final defaultHomePageValue:I

.field private final defaultHotseatCount:I

.field private final defaultWorkspaceCellX:I

.field private final defaultWorkspaceCellY:I

.field private final defaultWorkspaceFrontCellX:I

.field private final defaultWorkspaceFrontCellY:I

.field private final fileName:Ljava/lang/String;

.field private final folderGrid:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private final folderGridForCover:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private final homeUpDataSource$delegate:Lmm/d;

.field private final hotseatCount:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final hotseatCountForCover:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final isDexSpace:Z

.field private final isEasySpace:Z

.field private final isLargeTablet$delegate:Lmm/d;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final workspaceCellX:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final workspaceCellXForCover:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final workspaceCellY:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final workspaceCellYForCover:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/t;

    const-class v2, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-direct {v1, v2}, Lkotlin/jvm/internal/t;-><init>(Ljava/lang/Class;)V

    sget-object v2, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->$$delegatedProperties:[Lbn/o;

    new-instance v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->Companion:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$Companion;

    const-string v0, "pref_apps_button_setting"

    invoke-static {v0}, Ltm/a;->b(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->APPS_BUTTON_SETTING:Lj1/d;

    const-string v0, "Workspace.CellX"

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->WORKSPACE_CELLX:Lj1/d;

    const-string v0, "Workspace.CellY"

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->WORKSPACE_CELLY:Lj1/d;

    const-string v0, "Workspace.Hotseat.Count"

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->WORKSPACE_HOTSEAT_COUNT:Lj1/d;

    const-string v0, "Apps.CellX"

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->APPLIST_CELLX:Lj1/d;

    const-string v0, "Apps.CellY"

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->APPLIST_CELLY:Lj1/d;

    new-instance v0, Lj1/d;

    const-string v1, "AppsStage.ViewType"

    invoke-direct {v0, v1}, Lj1/d;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->APPLIST_VIEW_TYPE:Lj1/d;

    new-instance v0, Lj1/d;

    const-string v1, "Folder.Grid"

    invoke-direct {v0, v1}, Lj1/d;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FOLDER_GRID:Lj1/d;

    new-instance v0, Lj1/d;

    const-string v1, "front_Folder.Grid"

    invoke-direct {v0, v1}, Lj1/d;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_FOLDER_GRID:Lj1/d;

    const-string v0, "pref_default_home_page"

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->DEFAULT_HOME_PAGE:Lj1/d;

    const-string v0, "pref_default_cover_home_page"

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->DEFAULT_COVER_HOME_PAGE:Lj1/d;

    const-string v0, "front_Workspace.CellX"

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_WORKSPACE_CELLX:Lj1/d;

    const-string v0, "front_Workspace.CellY"

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_WORKSPACE_CELLY:Lj1/d;

    const-string v0, "front_Workspace.Hotseat.Count"

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_WORKSPACE_HOTSEAT_COUNT:Lj1/d;

    const-string v0, "front_Apps.CellX"

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_APPLIST_CELLX:Lj1/d;

    const-string v0, "front_Apps.CellY"

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_APPLIST_CELLY:Lj1/d;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    const-string v5, "context"

    invoke-static {v1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "fileName"

    invoke-static {v2, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "scope"

    invoke-static {v3, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "spaceName"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->context:Landroid/content/Context;

    iput-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->fileName:Ljava/lang/String;

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static/range {p2 .. p2}, Lzn/a;->S(Ljava/lang/String;)Li1/b;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->dataStore$delegate:Lxm/c;

    new-instance v2, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$isLargeTablet$2;

    invoke-direct {v2, v0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$isLargeTablet$2;-><init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->isLargeTablet$delegate:Lmm/d;

    const-string v2, "Easy"

    invoke-static {v4, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->isEasySpace:Z

    const-string v3, "Dex"

    invoke-static {v4, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    iput-boolean v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->isDexSpace:Z

    const/16 v4, 0x8

    const/4 v5, 0x6

    const/4 v6, 0x3

    const/4 v7, 0x4

    if-eqz v2, :cond_1

    sget-object v8, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v8

    if-eqz v8, :cond_0

    goto :goto_1

    :cond_0
    move v8, v6

    goto :goto_2

    :cond_1
    if-eqz v3, :cond_2

    const/16 v8, 0xe

    goto :goto_2

    :cond_2
    sget-object v8, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->isLargeTablet()Z

    move-result v8

    if-nez v8, :cond_3

    goto :goto_0

    :cond_3
    move v8, v4

    goto :goto_2

    :cond_4
    invoke-virtual {v8}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v8

    if-eqz v8, :cond_5

    :goto_0
    move v8, v5

    goto :goto_2

    :cond_5
    :goto_1
    move v8, v7

    :goto_2
    iput v8, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultWorkspaceCellX:I

    const/4 v9, 0x5

    if-eqz v2, :cond_6

    move v3, v7

    goto :goto_4

    :cond_6
    if-eqz v3, :cond_7

    const/4 v3, 0x7

    goto :goto_4

    :cond_7
    sget-object v3, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->isLargeTablet()Z

    goto :goto_3

    :cond_8
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    :goto_3
    move v3, v9

    :goto_4
    iput v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultWorkspaceCellY:I

    if-eqz v2, :cond_a

    sget-object v10, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v10

    if-eqz v10, :cond_9

    goto :goto_6

    :cond_9
    move v10, v6

    goto :goto_7

    :cond_a
    sget-object v10, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v11

    if-eqz v11, :cond_c

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->isLargeTablet()Z

    move-result v10

    if-nez v10, :cond_b

    goto :goto_5

    :cond_b
    move v10, v4

    goto :goto_7

    :cond_c
    invoke-virtual {v10}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v10

    if-eqz v10, :cond_d

    :goto_5
    move v10, v5

    goto :goto_7

    :cond_d
    :goto_6
    move v10, v7

    :goto_7
    iput v10, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultApplistCellX:I

    if-eqz v2, :cond_e

    goto :goto_9

    :cond_e
    sget-object v11, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v12

    if-eqz v12, :cond_f

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->isLargeTablet()Z

    goto :goto_9

    :cond_f
    invoke-virtual {v11}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v12

    if-eqz v12, :cond_10

    goto :goto_8

    :cond_10
    invoke-virtual {v11}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFlipModel()Z

    move-result v11

    if-eqz v11, :cond_11

    :goto_8
    move v11, v5

    goto :goto_a

    :cond_11
    :goto_9
    move v11, v9

    :goto_a
    iput v11, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultApplistCellY:I

    if-eqz v2, :cond_12

    move v12, v6

    goto :goto_b

    :cond_12
    move v12, v7

    :goto_b
    iput v12, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultWorkspaceFrontCellX:I

    iput v9, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultWorkspaceFrontCellY:I

    if-eqz v2, :cond_13

    move v13, v6

    goto :goto_c

    :cond_13
    move v13, v7

    :goto_c
    iput v13, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultApplistFrontCellX:I

    if-eqz v2, :cond_14

    move v5, v9

    :cond_14
    iput v5, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultApplistFrontCellY:I

    if-eqz v2, :cond_15

    goto :goto_d

    :cond_15
    sget-object v14, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v15

    if-eqz v15, :cond_16

    move v14, v9

    goto :goto_e

    :cond_16
    invoke-virtual {v14}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v14

    if-eqz v14, :cond_17

    move v14, v7

    goto :goto_e

    :cond_17
    :goto_d
    move v14, v6

    :goto_e
    iput v14, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultFolderCellX:I

    if-eqz v2, :cond_18

    goto :goto_f

    :cond_18
    sget-object v15, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v15}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v16

    if-eqz v16, :cond_19

    :goto_f
    move v15, v6

    goto :goto_10

    :cond_19
    invoke-virtual {v15}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move v15, v7

    :goto_10
    iput v15, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultFolderCellY:I

    if-eqz v2, :cond_1b

    sget-object v1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v1

    if-eqz v1, :cond_1a

    move v4, v7

    goto :goto_11

    :cond_1a
    move v4, v6

    goto :goto_11

    :cond_1b
    sget-object v6, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v7

    if-eqz v7, :cond_1c

    sget-object v6, Lcom/honeyspace/ui/common/util/ResourceUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/ResourceUtil;

    invoke-virtual {v6, v1}, Lcom/honeyspace/ui/common/util/ResourceUtil;->getScreenInches(Landroid/content/Context;)D

    move-result-wide v6

    const-wide/high16 v16, 0x4024000000000000L    # 10.0

    cmpl-double v1, v6, v16

    if-ltz v1, :cond_1e

    const/16 v4, 0xe

    goto :goto_11

    :cond_1c
    invoke-virtual {v6}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_11

    :cond_1d
    move v4, v9

    :cond_1e
    :goto_11
    iput v4, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultHotseatCount:I

    iput v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultHomePageValue:I

    iput-boolean v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultAppsButtonEnabled:Z

    sget-object v1, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->APPS_BUTTON_SETTING:Lj1/d;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    new-instance v7, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$special$$inlined$createFlow$1;

    const/4 v9, 0x0

    invoke-direct {v7, v0, v6, v1, v9}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$special$$inlined$createFlow$1;-><init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    const/4 v1, 0x1

    invoke-static {v9, v7, v1, v9}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v6

    iput-object v6, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_appsButton:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v6}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v6

    iput-object v6, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->appsButton:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v6, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->WORKSPACE_CELLX:Lj1/d;

    invoke-direct {v0, v6, v8}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->createGridFlow(Lj1/d;I)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v6

    iput-object v6, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_workspaceCellX:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v6}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v6

    iput-object v6, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->workspaceCellX:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v6, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_WORKSPACE_CELLX:Lj1/d;

    invoke-direct {v0, v6, v12}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->createGridFlowForCover(Lj1/d;I)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v6

    iput-object v6, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_workspaceCellXForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz v6, :cond_1f

    invoke-static {v6}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v6

    goto :goto_12

    :cond_1f
    move-object v6, v9

    :goto_12
    iput-object v6, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->workspaceCellXForCover:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v6, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->WORKSPACE_CELLY:Lj1/d;

    invoke-direct {v0, v6, v3}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->createGridFlow(Lj1/d;I)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_workspaceCellY:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v3}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->workspaceCellY:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v3, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_WORKSPACE_CELLY:Lj1/d;

    const/4 v6, 0x5

    invoke-direct {v0, v3, v6}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->createGridFlowForCover(Lj1/d;I)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_workspaceCellYForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz v3, :cond_20

    invoke-static {v3}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    goto :goto_13

    :cond_20
    move-object v3, v9

    :goto_13
    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->workspaceCellYForCover:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v3, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->WORKSPACE_HOTSEAT_COUNT:Lj1/d;

    invoke-direct {v0, v3, v4}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->createGridFlow(Lj1/d;I)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_hotseatCount:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v3}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->hotseatCount:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v3, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_WORKSPACE_HOTSEAT_COUNT:Lj1/d;

    const/4 v4, 0x5

    invoke-direct {v0, v3, v4}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->createGridFlowForCover(Lj1/d;I)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_hotseatCountForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz v3, :cond_21

    invoke-static {v3}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    goto :goto_14

    :cond_21
    move-object v3, v9

    :goto_14
    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->hotseatCountForCover:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v3, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->APPLIST_CELLX:Lj1/d;

    invoke-direct {v0, v3, v10}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->createGridFlow(Lj1/d;I)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_applistCellX:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v3}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->applistCellX:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v3, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_APPLIST_CELLX:Lj1/d;

    invoke-direct {v0, v3, v13}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->createGridFlowForCover(Lj1/d;I)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_applistCellXForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz v3, :cond_22

    invoke-static {v3}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    goto :goto_15

    :cond_22
    move-object v3, v9

    :goto_15
    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->applistCellXForCover:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v3, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->APPLIST_CELLY:Lj1/d;

    invoke-direct {v0, v3, v11}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->createGridFlow(Lj1/d;I)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_applistCellY:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v3}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->applistCellY:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v3, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_APPLIST_CELLY:Lj1/d;

    invoke-direct {v0, v3, v5}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->createGridFlowForCover(Lj1/d;I)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_applistCellYForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz v3, :cond_23

    invoke-static {v3}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    goto :goto_16

    :cond_23
    move-object v3, v9

    :goto_16
    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->applistCellYForCover:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v3, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->APPLIST_VIEW_TYPE:Lj1/d;

    sget-object v4, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->CUSTOM_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$special$$inlined$createFlow$2;

    invoke-direct {v5, v0, v4, v3, v9}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$special$$inlined$createFlow$2;-><init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    invoke-static {v9, v5, v1, v9}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_applistSortType:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v3}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->applistSortType:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v3, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->DEFAULT_HOME_PAGE:Lj1/d;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$special$$inlined$createFlow$3;

    invoke-direct {v5, v0, v4, v3, v9}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$special$$inlined$createFlow$3;-><init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    invoke-static {v9, v5, v1, v9}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_defaultHomePage:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v3}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultHomePage:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v3, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->DEFAULT_COVER_HOME_PAGE:Lj1/d;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v4, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v5

    if-nez v5, :cond_24

    move-object v2, v9

    goto :goto_17

    :cond_24
    new-instance v5, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$special$$inlined$createFlowForCover$1;

    invoke-direct {v5, v0, v2, v3, v9}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$special$$inlined$createFlowForCover$1;-><init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    invoke-static {v9, v5, v1, v9}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    :goto_17
    iput-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_defaultCoverHomePage:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz v2, :cond_25

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    goto :goto_18

    :cond_25
    move-object v2, v9

    :goto_18
    iput-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultCoverHomePage:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v2, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FOLDER_GRID:Lj1/d;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "X"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$special$$inlined$default$1;

    invoke-direct {v6, v0, v3, v2, v9}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$special$$inlined$default$1;-><init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    invoke-static {v9, v6, v1, v9}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {v0, v2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->toPoint(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_folderGrid:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->folderGrid:Lkotlinx/coroutines/flow/StateFlow;

    invoke-virtual {v4}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v2

    if-eqz v2, :cond_26

    sget-object v2, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_FOLDER_GRID:Lj1/d;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$special$$inlined$default$2;

    invoke-direct {v4, v0, v3, v2, v9}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$special$$inlined$default$2;-><init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    invoke-static {v9, v4, v1, v9}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->toPoint(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    goto :goto_19

    :cond_26
    move-object v1, v9

    :goto_19
    iput-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_folderGridForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz v1, :cond_27

    invoke-static {v1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v9

    :cond_27
    iput-object v9, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->folderGridForCover:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v1, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2;-><init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->homeUpDataSource$delegate:Lmm/d;

    return-void
.end method

.method public static final synthetic access$getAPPLIST_CELLX$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->APPLIST_CELLX:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getAPPLIST_CELLY$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->APPLIST_CELLY:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getAPPLIST_VIEW_TYPE$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->APPLIST_VIEW_TYPE:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getAPPS_BUTTON_SETTING$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->APPS_BUTTON_SETTING:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getDEFAULT_COVER_HOME_PAGE$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->DEFAULT_COVER_HOME_PAGE:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getDEFAULT_HOME_PAGE$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->DEFAULT_HOME_PAGE:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getDataStore(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Landroid/content/Context;)Lg1/h;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getDataStore(Landroid/content/Context;)Lg1/h;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getDefaultHotseatCount$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultHotseatCount:I

    return p0
.end method

.method public static final synthetic access$getFOLDER_GRID$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FOLDER_GRID:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getFRONT_APPLIST_CELLX$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_APPLIST_CELLX:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getFRONT_APPLIST_CELLY$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_APPLIST_CELLY:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getFRONT_FOLDER_GRID$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_FOLDER_GRID:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getFRONT_WORKSPACE_CELLX$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_WORKSPACE_CELLX:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getFRONT_WORKSPACE_CELLY$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_WORKSPACE_CELLY:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getFRONT_WORKSPACE_HOTSEAT_COUNT$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->FRONT_WORKSPACE_HOTSEAT_COUNT:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getWORKSPACE_CELLX$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->WORKSPACE_CELLX:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getWORKSPACE_CELLY$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->WORKSPACE_CELLY:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getWORKSPACE_HOTSEAT_COUNT$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->WORKSPACE_HOTSEAT_COUNT:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$get_applistCellX$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_applistCellX:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_applistCellXForCover$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_applistCellXForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_applistCellY$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_applistCellY:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_applistCellYForCover$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_applistCellYForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_applistSortType$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_applistSortType:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_appsButton$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_appsButton:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_defaultCoverHomePage$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_defaultCoverHomePage:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_defaultHomePage$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_defaultHomePage:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_folderGrid$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_folderGrid:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_folderGridForCover$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_folderGridForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_hotseatCount$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_hotseatCount:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_hotseatCountForCover$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_hotseatCountForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_workspaceCellX$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_workspaceCellX:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_workspaceCellXForCover$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_workspaceCellXForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_workspaceCellY$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_workspaceCellY:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_workspaceCellYForCover$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_workspaceCellYForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$toPoint(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Ljava/lang/String;)Landroid/graphics/Point;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->toPoint(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object p0

    return-object p0
.end method

.method private final createFlow(Lj1/d;Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lj1/d;",
            "TT;)",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "TT;>;"
        }
    .end annotation

    invoke-static {}, Lgi/k;->Y()V

    const/4 p0, 0x0

    throw p0
.end method

.method private final createFlowForCover(Lj1/d;Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lj1/d;",
            "TT;)",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "TT;>;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    invoke-static {}, Lgi/k;->Y()V

    throw p1
.end method

.method private final createGridFlow(Lj1/d;I)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lj1/d;",
            "I)",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$createGridFlow$$inlined$default$1;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v0, p1, v2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$createGridFlow$$inlined$default$1;-><init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x1

    invoke-static {v2, v1, p0, v2}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const/4 p1, 0x3

    if-ge p0, p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "[Error] createFlow default value : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BasePreferenceDataSource"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    move p2, p0

    :goto_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    return-object p0
.end method

.method private final createGridFlowForCover(Lj1/d;I)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lj1/d;",
            "I)",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->createGridFlow(Lj1/d;I)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    return-object p0
.end method

.method private final default(Lj1/d;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Lj1/d;",
            "TR;)TR;"
        }
    .end annotation

    invoke-static {}, Lgi/k;->Y()V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getDataStore(Landroid/content/Context;)Lg1/h;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Lg1/h;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->dataStore$delegate:Lxm/c;

    sget-object v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {p0, p1, v0}, Lxm/c;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lg1/h;

    return-object p0
.end method

.method private final getHomeUpDataSource()Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->homeUpDataSource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;

    return-object p0
.end method

.method private final isIntString(Ljava/lang/String;)Z
    .locals 0

    if-eqz p1, :cond_0

    invoke-static {p1}, Ldn/l;->e0(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isLargeTablet()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->isLargeTablet$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final parseFolderGrid(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultFolderCellX:I

    iget v1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultFolderCellY:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "X"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-nez p1, :cond_0

    move-object p1, v1

    :cond_0
    const/4 v2, 0x0

    invoke-static {p1, v0, v2}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_1

    move-object p1, v1

    :cond_1
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_2

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    :cond_2
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->isIntString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->isIntString(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_4

    :cond_3
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    :cond_4
    return-object p1
.end method

.method public static synthetic save$suspendImpl(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lcom/honeyspace/sdk/database/field/DisplayType;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->context:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getDataStore(Landroid/content/Context;)Lg1/h;

    move-result-object v0

    new-instance v7, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p0

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$save$2;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v7, p4}, Lxn/s;->p(Lg1/h;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method private final toPoint(Ljava/lang/String;)Landroid/graphics/Point;
    .locals 2

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->parseFolderGrid(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    new-instance p1, Landroid/graphics/Point;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-direct {p1, v0, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object p1
.end method


# virtual methods
.method public getApplistCellX()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->applistCellX:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getApplistCellXForCover()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->applistCellXForCover:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getApplistCellY()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->applistCellY:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getApplistCellYForCover()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->applistCellYForCover:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getApplistSortType()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->applistSortType:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getAppsButton()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->appsButton:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getDefaultCoverHomePage()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultCoverHomePage:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getDefaultHomePage()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->defaultHomePage:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getEasyModeWidgetDataSource(I)Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "easy_mode_widget_theme_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "easy_mode_type_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "easy_mode_widget_transparency_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "easy_mode_widget_dark_mode_match_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ltm/a;->b(Ljava/lang/String;)Lj1/d;

    move-result-object v6

    new-instance p1, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;

    move-object v1, p1

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;-><init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Lj1/d;Lj1/d;Lj1/d;Lj1/d;)V

    return-object p1
.end method

.method public getFolderGrid()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->folderGrid:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getFolderGridForCover()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->folderGridForCover:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getHomeUpDataSource()Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;

    move-result-object p0

    return-object p0
.end method

.method public getHotseatCount()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->hotseatCount:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getHotseatCountForCover()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->hotseatCountForCover:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public getSharedPreferencesFileName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->fileName:Ljava/lang/String;

    return-object p0
.end method

.method public getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->workspaceCellX:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getWorkspaceCellXForCover()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->workspaceCellXForCover:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->workspaceCellY:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getWorkspaceCellYForCover()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->workspaceCellYForCover:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final migrateFolderGrid(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;

    iget v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;-><init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;->L$3:Ljava/lang/Object;

    check-cast p0, Ljava/util/Iterator;

    iget-object p1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;->L$2:Ljava/lang/Object;

    check-cast p1, Landroid/content/SharedPreferences$Editor;

    iget-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;->L$1:Ljava/lang/Object;

    check-cast v2, Landroid/content/SharedPreferences;

    iget-object v4, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->context:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const/4 v4, 0x2

    new-array v4, v4, [Lmm/f;

    new-instance v5, Lmm/f;

    const-string v6, "pref_folder_grid"

    const-string v7, "Folder.Grid"

    invoke-direct {v5, v6, v7}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v5, v4, v2

    new-instance v2, Lmm/f;

    const-string v5, "pref_folder_grid_front"

    const-string v6, "front_Folder.Grid"

    invoke-direct {v2, v5, v6}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v2, v4, v3

    invoke-static {v4}, Lnm/u;->u0([Lmm/f;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v11, p1

    move-object p1, p0

    move-object p0, v2

    move-object v2, v11

    :cond_3
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_3

    const/4 v8, 0x0

    const/4 v9, 0x4

    const/4 v10, 0x0

    iput-object p1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;->L$0:Ljava/lang/Object;

    iput-object v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;->L$1:Ljava/lang/Object;

    iput-object p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;->L$2:Ljava/lang/Object;

    iput-object p0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;->L$3:Ljava/lang/Object;

    iput v3, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$migrateFolderGrid$1;->label:I

    move-object v4, p1

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v0

    invoke-static/range {v4 .. v10}, Lcom/honeyspace/sdk/source/PreferenceDataSource$DefaultImpls;->save$default(Lcom/honeyspace/sdk/source/PreferenceDataSource;Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_4

    return-object v1

    :cond_4
    move-object v4, p1

    move-object p1, p2

    :goto_2
    move-object p2, p1

    move-object p1, v4

    goto :goto_1

    :cond_5
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public save(Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lcom/honeyspace/sdk/database/field/DisplayType;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->save$suspendImpl(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public setDefaultAppsGrid(II)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_applistCellX:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_applistCellY:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public setDefaultFrontHomeGrid(II)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_workspaceCellXForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_workspaceCellYForCover:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public setDefaultHomeGrid(II)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_workspaceCellX:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->_workspaceCellY:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method
