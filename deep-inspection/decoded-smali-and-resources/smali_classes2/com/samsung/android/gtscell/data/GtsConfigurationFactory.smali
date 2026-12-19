.class public final Lcom/samsung/android/gtscell/data/GtsConfigurationFactory;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/gtscell/data/GtsConfigurationFactory$GtsAndroidConfiguration;,
        Lcom/samsung/android/gtscell/data/GtsConfigurationFactory$GtsSepConfiguration;
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/samsung/android/gtscell/data/GtsConfigurationFactory;

.field private static final RO_BUILD_CHARACTERISTICS:Ljava/lang/String; = "ro.build.characteristics"

.field private static final RO_CSC_COUNTRY_CODE:Ljava/lang/String; = "ro.csc.country_code"

.field private static final RO_CSC_SALES_CODE:Ljava/lang/String; = "ro.csc.sales_code"

.field private static final RO_DEVICE_NAME:Ljava/lang/String; = "ro.product.vendor.device"

.field private static final RO_PRODUCT_NAME:Ljava/lang/String; = "ro.product.name"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/samsung/android/gtscell/data/GtsConfigurationFactory;

    invoke-direct {v0}, Lcom/samsung/android/gtscell/data/GtsConfigurationFactory;-><init>()V

    sput-object v0, Lcom/samsung/android/gtscell/data/GtsConfigurationFactory;->INSTANCE:Lcom/samsung/android/gtscell/data/GtsConfigurationFactory;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final make(Landroid/content/Context;)Lcom/samsung/android/gtscell/data/GtsConfiguration;
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    sget-object p0, Lcom/samsung/android/gtscell/utils/Config;->INSTANCE:Lcom/samsung/android/gtscell/utils/Config;

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/utils/Config;->isSamsungDevice()Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/samsung/android/gtscell/data/GtsConfigurationFactory$GtsSepConfiguration;->INSTANCE:Lcom/samsung/android/gtscell/data/GtsConfigurationFactory$GtsSepConfiguration;

    invoke-virtual {p0, p1}, Lcom/samsung/android/gtscell/data/GtsConfigurationFactory$GtsSepConfiguration;->make(Landroid/content/Context;)Lcom/samsung/android/gtscell/data/GtsConfiguration;

    move-result-object p0

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/samsung/android/gtscell/data/GtsConfigurationFactory$GtsAndroidConfiguration;->INSTANCE:Lcom/samsung/android/gtscell/data/GtsConfigurationFactory$GtsAndroidConfiguration;

    invoke-virtual {p0, p1}, Lcom/samsung/android/gtscell/data/GtsConfigurationFactory$GtsAndroidConfiguration;->make(Landroid/content/Context;)Lcom/samsung/android/gtscell/data/GtsConfiguration;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {p0}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object p0

    :goto_0
    invoke-static {p0}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    sget-object p0, Lcom/samsung/android/gtscell/data/GtsConfigurationFactory$GtsAndroidConfiguration;->INSTANCE:Lcom/samsung/android/gtscell/data/GtsConfigurationFactory$GtsAndroidConfiguration;

    invoke-virtual {p0, p1}, Lcom/samsung/android/gtscell/data/GtsConfigurationFactory$GtsAndroidConfiguration;->make(Landroid/content/Context;)Lcom/samsung/android/gtscell/data/GtsConfiguration;

    move-result-object p0

    :goto_1
    check-cast p0, Lcom/samsung/android/gtscell/data/GtsConfiguration;

    return-object p0
.end method
