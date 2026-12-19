.class public final Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventContract;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final ACTION_IP_ROTATE_EVENT:Ljava/lang/String; = "com.sec.android.app.launcher.ACTION_IP_ROTATE_EVENT"

.field public static final ACTION_TIME_EXPIRED:Ljava/lang/String; = "com.sec.android.app.launcher.ACTION_TIME_EXPIRED"

.field public static final INSTANCE:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventContract;

.field public static final STACKED_WIDGET_DEBUG:Z = true


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventContract;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventContract;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventContract;->INSTANCE:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventContract;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
