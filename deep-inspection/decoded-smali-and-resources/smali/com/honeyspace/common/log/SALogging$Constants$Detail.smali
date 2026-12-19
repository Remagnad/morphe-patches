.class public final Lcom/honeyspace/common/log/SALogging$Constants$Detail;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/log/SALogging$Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Detail"
.end annotation


# static fields
.field public static final CLOSE_BY_BACK_KEY:Ljava/lang/String; = "1"

.field public static final CLOSE_BY_HOME_KEY:Ljava/lang/String; = "3"

.field public static final CLOSE_BY_OTHERS:Ljava/lang/String; = "4"

.field public static final CLOSE_BY_TAP:Ljava/lang/String; = "2"

.field public static final DEEP_SHORTCUT_TYPE:Ljava/lang/String; = "DeepShortcut"

.field public static final DETAIL_VALUE_1:Ljava/lang/String; = "1"

.field public static final DETAIL_VALUE_2:Ljava/lang/String; = "2"

.field public static final FOLDER_TYPE:Ljava/lang/String; = "Folder"

.field public static final INSTANCE:Lcom/honeyspace/common/log/SALogging$Constants$Detail;

.field public static final ITEMS_ADDED_TO_HOTSEAT_FROM_APPS:Ljava/lang/String; = "2"

.field public static final ITEMS_ADDED_TO_HOTSEAT_FROM_ETC:Ljava/lang/String; = "3"

.field public static final ITEMS_ADDED_TO_HOTSEAT_FROM_HOME:Ljava/lang/String; = "1"

.field public static final ITEM_CLICK_APP:Ljava/lang/String; = "3"

.field public static final ITEM_CLICK_APP_FOLDER:Ljava/lang/String; = "6"

.field public static final ITEM_CLICK_DEEP_SHORTCUT_POSTFIX:Ljava/lang/String; = "DeepShortcut"

.field public static final ITEM_CLICK_HOME:Ljava/lang/String; = "1"

.field public static final ITEM_CLICK_HOME_FOLDER:Ljava/lang/String; = "4"

.field public static final ITEM_CLICK_HOTSEAT:Ljava/lang/String; = "2"

.field public static final ITEM_CLICK_HOTSEAT_FOLDER:Ljava/lang/String; = "5"

.field public static final ITEM_CLICK_PAIR_SHORTCUT_POSTFIX:Ljava/lang/String; = "PairedShortcut"

.field public static final ITEM_CLICK_SHORTCUT_POSTFIX:Ljava/lang/String; = "Shortcut"

.field public static final KEY_DET:Ljava/lang/String; = "det"

.field public static final KEY_LOCATION:Ljava/lang/String; = "Location"

.field public static final KEY_LOCATION_DETAIL:Ljava/lang/String; = "LocationDetail"

.field public static final KEY_METHOD:Ljava/lang/String; = "Method"

.field public static final KEY_PACKAGE_NAME:Ljava/lang/String; = "PackageName"

.field public static final KEY_TYPE:Ljava/lang/String; = "type"

.field public static final LAUNCHED_IN_DEX:Ljava/lang/String; = "2"

.field public static final LAUNCHED_IN_HOME:Ljava/lang/String; = "1"

.field public static final LOCATION_HOTSEAT:Ljava/lang/String; = "Hotseat"

.field public static final LOCATION_RECENTS:Ljava/lang/String; = "Recents"

.field public static final NEW_DEX_HOTSEAT_ITEM_POSITION:Ljava/lang/String; = "HotseatLocation"

.field public static final NEW_DEX_RUNNING_ITEM_POSITION:Ljava/lang/String; = "RunningLocation"

.field public static final PAIR_APPS_TYPE:Ljava/lang/String; = "PairedShortcut"

.field public static final PIN_REQUEST_ADD_BUTTON:I = 0x2

.field public static final PIN_REQUEST_LONG_CLICK:I = 0x1

.field public static final SEPARATOR:Ljava/lang/String; = "_"

.field public static final SHORTCUT_TYPE:Ljava/lang/String; = "Shortcut"

.field public static final TYPE_NORMAL_WIDGET:Ljava/lang/String; = "1"

.field public static final TYPE_STACKED_WIDGET:Ljava/lang/String; = "2"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/log/SALogging$Constants$Detail;

    invoke-direct {v0}, Lcom/honeyspace/common/log/SALogging$Constants$Detail;-><init>()V

    sput-object v0, Lcom/honeyspace/common/log/SALogging$Constants$Detail;->INSTANCE:Lcom/honeyspace/common/log/SALogging$Constants$Detail;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
