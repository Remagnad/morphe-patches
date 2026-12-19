.class public final Lcom/samsung/android/gtscell/utils/Config;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final BUILD_MANUFACTURER:Ljava/lang/String;

.field public static final INSTANCE:Lcom/samsung/android/gtscell/utils/Config;

.field private static final SAMSUNG:Ljava/lang/String; = "SAMSUNG"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/samsung/android/gtscell/utils/Config;

    invoke-direct {v0}, Lcom/samsung/android/gtscell/utils/Config;-><init>()V

    sput-object v0, Lcom/samsung/android/gtscell/utils/Config;->INSTANCE:Lcom/samsung/android/gtscell/utils/Config;

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sput-object v0, Lcom/samsung/android/gtscell/utils/Config;->BUILD_MANUFACTURER:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final isSamsungDevice()Z
    .locals 2

    sget-object p0, Lcom/samsung/android/gtscell/utils/Config;->BUILD_MANUFACTURER:Ljava/lang/String;

    const-string v0, "SAMSUNG"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method
