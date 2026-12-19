.class public final Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Model;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Model"
.end annotation


# static fields
.field public static final COLUMN_CONFIG_VERSION:Ljava/lang/String; = "config_version"

.field public static final COLUMN_DATA_VERSION:Ljava/lang/String; = "data_version"

.field public static final COLUMN_IS_MODEL_DOWNLOADED:Ljava/lang/String; = "is_model_downloaded"

.field public static final COLUMN_IS_MODEL_PROCESSED:Ljava/lang/String; = "is_model_processed"

.field public static final COLUMN_IS_UN_METERED:Ljava/lang/String; = "is_un_metered"

.field public static final COLUMN_IS_VALID:Ljava/lang/String; = "is_valid"

.field public static final COLUMN_MISC:Ljava/lang/String; = "misc"

.field public static final COLUMN_MODEL_ID:Ljava/lang/String; = "model_id"

.field public static final COLUMN_MODEL_NAME:Ljava/lang/String; = "model_name"

.field public static final COLUMN_UPDATE_TIME:Ljava/lang/String; = "update_time"

.field public static final COLUMN_UPDATE_TYPE:Ljava/lang/String; = "update_type"

.field public static final COLUMN_VALID_THROUGH:Ljava/lang/String; = "valid_through"

.field public static final COLUMN_VERSION_NAME:Ljava/lang/String; = "version_name"

.field public static final COLUMN_WORK_TYPE:Ljava/lang/String; = "work_type"

.field public static final INSTANCE:Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Model;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Model;

    invoke-direct {v0}, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Model;-><init>()V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Model;->INSTANCE:Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Model;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
