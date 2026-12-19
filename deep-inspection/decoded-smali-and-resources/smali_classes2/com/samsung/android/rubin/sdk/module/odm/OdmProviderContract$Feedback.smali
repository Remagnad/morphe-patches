.class public final Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Feedback;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Feedback"
.end annotation


# static fields
.field public static final COLUMN_CREATE_TIME:Ljava/lang/String; = "create_time"

.field public static final COLUMN_DATA_VERSION:Ljava/lang/String; = "data_version"

.field public static final COLUMN_IS_UPLOADED:Ljava/lang/String; = "is_uploaded"

.field public static final COLUMN_MODEL_ID:Ljava/lang/String; = "model_id"

.field public static final COLUMN_MODEL_NAME:Ljava/lang/String; = "model_name"

.field public static final COLUMN_NETWORK_TYPE:Ljava/lang/String; = "network_type"

.field public static final COLUMN_RESULT:Ljava/lang/String; = "result"

.field public static final COLUMN_UPLOAD_TIME:Ljava/lang/String; = "upload_time"

.field public static final COLUMN_VERSION_NAME:Ljava/lang/String; = "version_name"

.field public static final INSTANCE:Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Feedback;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Feedback;

    invoke-direct {v0}, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Feedback;-><init>()V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Feedback;->INSTANCE:Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Feedback;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
