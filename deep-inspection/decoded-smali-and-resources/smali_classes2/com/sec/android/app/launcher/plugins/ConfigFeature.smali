.class public Lcom/sec/android/app/launcher/plugins/ConfigFeature;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final ATLEAST_SEP11:Z

.field public static final ATLEAST_SEP11_5:Z

.field public static final ATLEAST_SEP12:Z

.field public static final ATLEAST_SEP12_1:Z

.field public static final ATLEAST_SEP13:Z

.field public static final ATLEAST_SEP13_1:Z

.field static final ATLEAST_SEP9_5:Z

.field private static final SEP_VER:I

.field private static final SEP_VER_11:I = 0x1adb0

.field private static final SEP_VER_11_5:I = 0x1afa4

.field private static final SEP_VER_12:I = 0x1d4c0

.field private static final SEP_VER_12_1:I = 0x1d524

.field private static final SEP_VER_13:I = 0x1fbd0

.field private static final SEP_VER_13_1:I = 0x1fc34

.field private static final SEP_VER_9_5:I = 0x16184

.field private static final TAG:Ljava/lang/String; = "ConfigFeature"

.field private static final VARIANT_GED:Ljava/lang/String; = "ged"

.field private static final VARIANT_SEP_GLOBAL:Ljava/lang/String; = "sep_global"

.field private static final VARIANT_SEP_LOCAL:Ljava/lang/String; = "sep_local"

.field private static sGED:Ljava/lang/Boolean;

.field private static sRuntimeSEP:Ljava/lang/Boolean;

.field private static sSEPGlobal:Ljava/lang/Boolean;

.field private static sSEPLocal:Ljava/lang/Boolean;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    const-string v0, "ro.build.version.sep"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/android/app/launcher/plugins/SystemPropertiesWrapper;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/sec/android/app/launcher/plugins/ConfigFeature;->SEP_VER:I

    const v2, 0x1fc34

    const/4 v3, 0x1

    if-lt v0, v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    sput-boolean v2, Lcom/sec/android/app/launcher/plugins/ConfigFeature;->ATLEAST_SEP13_1:Z

    const v2, 0x1fbd0

    if-lt v0, v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    sput-boolean v2, Lcom/sec/android/app/launcher/plugins/ConfigFeature;->ATLEAST_SEP13:Z

    const v2, 0x1d524

    if-lt v0, v2, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    move v2, v1

    :goto_2
    sput-boolean v2, Lcom/sec/android/app/launcher/plugins/ConfigFeature;->ATLEAST_SEP12_1:Z

    const v2, 0x1d4c0

    if-lt v0, v2, :cond_3

    move v2, v3

    goto :goto_3

    :cond_3
    move v2, v1

    :goto_3
    sput-boolean v2, Lcom/sec/android/app/launcher/plugins/ConfigFeature;->ATLEAST_SEP12:Z

    const v2, 0x1adb0

    if-lt v0, v2, :cond_4

    move v2, v3

    goto :goto_4

    :cond_4
    move v2, v1

    :goto_4
    sput-boolean v2, Lcom/sec/android/app/launcher/plugins/ConfigFeature;->ATLEAST_SEP11:Z

    const v2, 0x16184

    if-lt v0, v2, :cond_5

    move v2, v3

    goto :goto_5

    :cond_5
    move v2, v1

    :goto_5
    sput-boolean v2, Lcom/sec/android/app/launcher/plugins/ConfigFeature;->ATLEAST_SEP9_5:Z

    const v2, 0x1afa4

    if-lt v0, v2, :cond_6

    move v1, v3

    :cond_6
    sput-boolean v1, Lcom/sec/android/app/launcher/plugins/ConfigFeature;->ATLEAST_SEP11_5:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isGEDPlatform()Z
    .locals 1

    invoke-static {}, Lcom/sec/android/app/launcher/plugins/ConfigFeature;->isSEPPlatform()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private static isSEPPlatform()Z
    .locals 3

    sget-object v0, Lcom/sec/android/app/launcher/plugins/ConfigFeature;->sRuntimeSEP:Ljava/lang/Boolean;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SEM_INT:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/sec/android/app/launcher/plugins/ConfigFeature;->sRuntimeSEP:Ljava/lang/Boolean;

    goto :goto_2

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    :try_start_1
    const-string v2, "ConfigFeature"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/sec/android/app/launcher/plugins/ConfigFeature;->sRuntimeSEP:Ljava/lang/Boolean;

    throw v1

    :cond_1
    :goto_2
    sget-object v0, Lcom/sec/android/app/launcher/plugins/ConfigFeature;->sRuntimeSEP:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method
