.class public Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingConstants;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final AUTHORITY:Ljava/lang/String; = "com.samsung.app.honeyspace.edge.settings.EdgeSALoggingProvider"

.field public static final DETAIL:Ljava/lang/String; = "detail"

.field public static final EVENT_ID:Ljava/lang/String; = "eventID"

.field public static final SA_LOGGING_CONTENT_URI:Landroid/net/Uri;

.field public static final SA_LOGGING_KEY:Ljava/lang/String; = "sa_logging"

.field public static final SCREEN_ID:Ljava/lang/String; = "screenID"

.field public static final SEND_EVENT_LOG:Ljava/lang/String; = "sendEventLog"

.field public static final SEND_EVENT_LOG_DETAIL:Ljava/lang/String; = "sendEventLogDetail"

.field public static final SEND_EVENT_LOG_VALUE:Ljava/lang/String; = "sendEventLogValue"

.field public static final SEND_EVENT_LOG_WITHOUT_SI:Ljava/lang/String; = "sendEventLogWithoutSI"

.field public static final SEND_SCREEN_LOG:Ljava/lang/String; = "sendScreenLog"

.field public static final UPDATE_STATUS_LOGGING_ITEM:Ljava/lang/String; = "updateStatusLoggingItem"

.field public static final VALUE:Ljava/lang/String; = "value"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "content://com.samsung.app.honeyspace.edge.settings.EdgeSALoggingProvider/sa_logging"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingConstants;->SA_LOGGING_CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
