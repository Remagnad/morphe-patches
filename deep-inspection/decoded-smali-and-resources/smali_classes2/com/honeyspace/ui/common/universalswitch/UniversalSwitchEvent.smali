.class public final Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchEvent;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final ACTION_ADD_TO_FOLDER:Ljava/lang/String; = "ADD_TO_FOLDER"

.field public static final ACTION_ADD_TO_HOME:Ljava/lang/String; = "ADD_TO_HOME"

.field public static final ACTION_CREATE_FOLDER:Ljava/lang/String; = "CREATE_FOLDER"

.field public static final ACTION_DELETE_FOLDER:Ljava/lang/String; = "DELETE_FOLDER"

.field public static final ACTION_DISABLE:Ljava/lang/String; = "DISABLE"

.field public static final ACTION_HOME_OPTIONS:Ljava/lang/String; = "HOME_OPTIONS"

.field public static final ACTION_MOVE:Ljava/lang/String; = "Move"

.field public static final ACTION_MOVE_DONE:Ljava/lang/String; = "DONE"

.field public static final ACTION_MOVE_THIS:Ljava/lang/String; = "MOVE_THIS"

.field public static final ACTION_MOVE_TO_APP:Ljava/lang/String; = "App"

.field public static final ACTION_MOVE_TO_FOLDER:Ljava/lang/String; = "Folder"

.field public static final ACTION_MOVE_TO_LEFT_PAGE:Ljava/lang/String; = "MOVE_TO_LEFT_PAGE"

.field public static final ACTION_MOVE_TO_OTHER:Ljava/lang/String; = "MOVE_TO_OTHER"

.field public static final ACTION_MOVE_TO_RIGHT_PAGE:Ljava/lang/String; = "MOVE_TO_RIGHT_PAGE"

.field public static final ACTION_QUICK_OPTIONS:Ljava/lang/String; = "QUICK_OPTIONS"

.field public static final ACTION_REMOVE:Ljava/lang/String; = "REMOVE"

.field public static final ACTION_REMOVE_FROM_HOME:Ljava/lang/String; = "REMOVE_FROM_HOME"

.field public static final ACTION_UNINSTALL:Ljava/lang/String; = "UNINSTALL"

.field public static final INSTANCE:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchEvent;

.field public static final KEY_ACTION_MENU:Ljava/lang/String; = "actionMenu"

.field public static final KEY_APPS_VIEW_TYPE:Ljava/lang/String; = "APPS_VIEW_TYPE"

.field public static final KEY_PACKAGE:Ljava/lang/String; = "APP_PACKAGE"

.field public static final KEY_TYPE:Ljava/lang/String; = "EDIT_HOME"

.field public static final KEY_X:Ljava/lang/String; = "X"

.field public static final KEY_Y:Ljava/lang/String; = "Y"

.field public static final MESSAGE_MOVE_APP:Ljava/lang/String; = "MOVE_APP"

.field public static final TYPE_APP:Ljava/lang/String; = "App"

.field public static final TYPE_APPS_FOLDER:Ljava/lang/String; = "Apps_Folder"

.field public static final TYPE_HOME_FOLDER:Ljava/lang/String; = "Home_Folder"

.field public static final TYPE_SHORTCUT:Ljava/lang/String; = "Shortcut"

.field public static final TYPE_SHORTCUT_HOME_ONLY:Ljava/lang/String; = "Shortcut_HomeOnly"

.field public static final TYPE_WIDGET:Ljava/lang/String; = "Widget"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchEvent;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchEvent;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchEvent;->INSTANCE:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchEvent;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
