.class public final Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$OdmResult;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OdmResult"
.end annotation


# static fields
.field public static final COLUMN_ANALYZED_TIMESTAMP:Ljava/lang/String; = "analyzed_timestamp"

.field public static final COLUMN_DATA:Ljava/lang/String; = "data"

.field public static final COLUMN_DATA_KEY:Ljava/lang/String; = "data_key"

.field public static final COLUMN_DATA_NAME:Ljava/lang/String; = "data_name"

.field public static final COLUMN_DATA_VERSION:Ljava/lang/String; = "data_version"

.field public static final INSTANCE:Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$OdmResult;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$OdmResult;

    invoke-direct {v0}, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$OdmResult;-><init>()V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$OdmResult;->INSTANCE:Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$OdmResult;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
