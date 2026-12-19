.class public final Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$WorkHistory;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WorkHistory"
.end annotation


# static fields
.field public static final COLUMN_CREATE_TIME:Ljava/lang/String; = "create_time"

.field public static final COLUMN_LOG:Ljava/lang/String; = "log"

.field public static final COLUMN_UPDATE_TIME:Ljava/lang/String; = "update_time"

.field public static final COLUMN_WORKER_ID:Ljava/lang/String; = "worker_id"

.field public static final COLUMN_WORKER_NAME:Ljava/lang/String; = "worker_name"

.field public static final COLUMN_WORK_STATE:Ljava/lang/String; = "work_state"

.field public static final INSTANCE:Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$WorkHistory;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$WorkHistory;

    invoke-direct {v0}, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$WorkHistory;-><init>()V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$WorkHistory;->INSTANCE:Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$WorkHistory;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
