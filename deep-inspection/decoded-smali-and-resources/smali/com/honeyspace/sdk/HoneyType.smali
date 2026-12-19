.class public final enum Lcom/honeyspace/sdk/HoneyType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/HoneyType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/HoneyType;

.field public static final enum APPICON:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum APPLIST:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum APPSEDGE:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum APPS_PICKER:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum APP_SCREEN:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum EDGE_FOLDER:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum FINDER:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum FOLDER:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum FROMRECENT:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum HISTORY:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum HOME_SCREEN:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum MORETASKS:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum OVERLAY_APPS:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum PAGE:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum PREVIEW_WINDOW:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum RECENT_SCREEN:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum RUNNINGTASKS:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum SEARCHBAR:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum STACKEDWIDGET:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum SUGGESTED_APPS:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum TASKBAR:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum TASKLIST:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum TASKSWITCHER:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum VERTICAL_APPLIST:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum WIDGETLIST:Lcom/honeyspace/sdk/HoneyType;

.field public static final enum WORKSPACE:Lcom/honeyspace/sdk/HoneyType;


# instance fields
.field private final type:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/HoneyType;
    .locals 3

    const/16 v0, 0x1b

    new-array v0, v0, [Lcom/honeyspace/sdk/HoneyType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->HOME_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->APP_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->SEARCHBAR:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->OVERLAY_APPS:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->APPS_PICKER:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->RECENT_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->TASKLIST:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->SUGGESTED_APPS:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->TASKBAR:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->HISTORY:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->RUNNINGTASKS:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->MORETASKS:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->PREVIEW_WINDOW:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->WIDGETLIST:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->FINDER:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->TASKSWITCHER:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0x14

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0x15

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0x16

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->APPSEDGE:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0x17

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->VERTICAL_APPLIST:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0x18

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->EDGE_FOLDER:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0x19

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->FROMRECENT:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->STACKEDWIDGET:Lcom/honeyspace/sdk/HoneyType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/4 v1, 0x0

    const-string v2, "homescreen"

    const-string v3, "HOME_SCREEN"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->HOME_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/4 v1, 0x1

    const-string v2, "workspace"

    const-string v3, "WORKSPACE"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/4 v1, 0x2

    const-string v2, "hotseat"

    const-string v3, "HOTSEAT"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/4 v1, 0x3

    const-string v2, "appscreen"

    const-string v3, "APP_SCREEN"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->APP_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/4 v1, 0x4

    const-string v2, "searchbar"

    const-string v3, "SEARCHBAR"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->SEARCHBAR:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/4 v1, 0x5

    const-string v2, "applist"

    const-string v3, "APPLIST"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/4 v1, 0x6

    const-string v2, "overlayapps"

    const-string v3, "OVERLAY_APPS"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->OVERLAY_APPS:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/4 v1, 0x7

    const-string v2, "appspicker"

    const-string v3, "APPS_PICKER"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->APPS_PICKER:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0x8

    const-string v2, "recentscreen"

    const-string v3, "RECENT_SCREEN"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->RECENT_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0x9

    const-string v2, "tasklist"

    const-string v3, "TASKLIST"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->TASKLIST:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0xa

    const-string v2, "suggestedapps"

    const-string v3, "SUGGESTED_APPS"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->SUGGESTED_APPS:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0xb

    const-string v2, "taskbar"

    const-string v3, "TASKBAR"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->TASKBAR:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0xc

    const-string v2, "history"

    const-string v3, "HISTORY"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->HISTORY:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0xd

    const-string v2, "runningtasks"

    const-string v3, "RUNNINGTASKS"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->RUNNINGTASKS:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0xe

    const-string v2, "moretasks"

    const-string v3, "MORETASKS"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->MORETASKS:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0xf

    const-string v2, "previewwindow"

    const-string v3, "PREVIEW_WINDOW"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->PREVIEW_WINDOW:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0x10

    const-string v2, "widgetlist"

    const-string v3, "WIDGETLIST"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->WIDGETLIST:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0x11

    const-string v2, "finder"

    const-string v3, "FINDER"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->FINDER:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0x12

    const-string v2, "taskswitcher"

    const-string v3, "TASKSWITCHER"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->TASKSWITCHER:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0x13

    const-string v2, "folder"

    const-string v3, "FOLDER"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0x14

    const-string v2, "appicon"

    const-string v3, "APPICON"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0x15

    const-string v2, "page"

    const-string v3, "PAGE"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0x16

    const-string v2, "appsedge"

    const-string v3, "APPSEDGE"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->APPSEDGE:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0x17

    const-string v2, "verticalapplist"

    const-string v3, "VERTICAL_APPLIST"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->VERTICAL_APPLIST:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0x18

    const-string v2, "edge folder"

    const-string v3, "EDGE_FOLDER"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->EDGE_FOLDER:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0x19

    const-string v2, "fromrecent"

    const-string v3, "FROMRECENT"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->FROMRECENT:Lcom/honeyspace/sdk/HoneyType;

    new-instance v0, Lcom/honeyspace/sdk/HoneyType;

    const/16 v1, 0x1a

    const-string v2, "stackedwidget"

    const-string v3, "STACKEDWIDGET"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/HoneyType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->STACKEDWIDGET:Lcom/honeyspace/sdk/HoneyType;

    invoke-static {}, Lcom/honeyspace/sdk/HoneyType;->$values()[Lcom/honeyspace/sdk/HoneyType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/HoneyType;->$VALUES:[Lcom/honeyspace/sdk/HoneyType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/honeyspace/sdk/HoneyType;->type:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneyType;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/HoneyType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/HoneyType;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->$VALUES:[Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/HoneyType;

    return-object v0
.end method


# virtual methods
.method public final getType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/HoneyType;->type:Ljava/lang/String;

    return-object p0
.end method
