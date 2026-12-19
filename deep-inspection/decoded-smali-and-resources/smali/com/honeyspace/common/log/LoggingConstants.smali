.class public final Lcom/honeyspace/common/log/LoggingConstants;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final ADD_WIDGET_BY_BUTTON:Ljava/lang/String; = "0"

.field public static final ADD_WIDGET_BY_LONG_PRESS:Ljava/lang/String; = "1"

.field public static final DND_REQUEST_FROM_APPS_EDGE:Ljava/lang/String; = "appsedge"

.field public static final DND_REQUEST_FROM_TASK_BAR:Ljava/lang/String; = "taskbar"

.field public static final EXTRA_DRAG_AND_DROP_REQUESTER:Ljava/lang/String; = "com.samsung.android.intent.extra.DRAG_AND_DROP_REQUESTER"

.field public static final INSTANCE:Lcom/honeyspace/common/log/LoggingConstants;

.field public static final QUIT_BY_BACK_KEY_IN_WIDGET:Ljava/lang/String; = "1"

.field public static final QUIT_BY_BACK_KEY_IN_WIDGET_FOLDER:Ljava/lang/String; = "1"

.field public static final QUIT_BY_HOME_KEY_IN_WIDGET:Ljava/lang/String; = "2"

.field public static final QUIT_BY_HOME_KEY_IN_WIDGET_FOLDER:Ljava/lang/String; = "3"

.field public static final QUIT_BY_TAP_IN_WIDGET_FOLDER:Ljava/lang/String; = "2"

.field public static final VALUE_A:Ljava/lang/String; = "a"

.field public static final VALUE_B:Ljava/lang/String; = "b"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/log/LoggingConstants;

    invoke-direct {v0}, Lcom/honeyspace/common/log/LoggingConstants;-><init>()V

    sput-object v0, Lcom/honeyspace/common/log/LoggingConstants;->INSTANCE:Lcom/honeyspace/common/log/LoggingConstants;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
