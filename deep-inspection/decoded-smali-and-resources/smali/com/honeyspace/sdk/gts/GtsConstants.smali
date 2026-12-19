.class public final Lcom/honeyspace/sdk/gts/GtsConstants;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final GTS_GRID_SPLIT:Ljava/lang/String; = "X"

.field public static final GTS_HOME_ONLY_KEY:Ljava/lang/String; = "Gts_HomeOnly"

.field public static final INSTANCE:Lcom/honeyspace/sdk/gts/GtsConstants;

.field public static final KEY_GTS_APPS_COVER_GRID:Ljava/lang/String; = "apps_cover_screen_grid"

.field public static final KEY_GTS_APPS_GRID:Ljava/lang/String; = "apps_screen_grid"

.field public static final KEY_GTS_FOLDER_COVER_GRID:Ljava/lang/String; = "folder_cover_grid"

.field public static final KEY_GTS_FOLDER_GRID:Ljava/lang/String; = "folder_grid"

.field public static final KEY_GTS_HOME_COVER_GRID:Ljava/lang/String; = "home_cover_screen_grid"

.field public static final KEY_GTS_HOME_GRID:Ljava/lang/String; = "home_screen_grid"

.field public static final KEY_GTS_HOME_ONLY:Ljava/lang/String; = "isHomeOnly"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/gts/GtsConstants;

    invoke-direct {v0}, Lcom/honeyspace/sdk/gts/GtsConstants;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/gts/GtsConstants;->INSTANCE:Lcom/honeyspace/sdk/gts/GtsConstants;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
