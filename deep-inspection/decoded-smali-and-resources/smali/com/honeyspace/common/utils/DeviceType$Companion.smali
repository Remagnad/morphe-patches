.class public final Lcom/honeyspace/common/utils/DeviceType$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/utils/DeviceType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/common/utils/DeviceType$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getDebugLevel()I
    .locals 2

    invoke-static {}, Lcom/honeyspace/common/utils/DeviceType;->access$getDebugLevel$cp()I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_4

    const-string p0, "ro.boot.debug_level"

    const-string v0, ""

    invoke-static {p0, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, "ro.debug_level"

    invoke-static {p0, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "0x4f4c"

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "0x494d"

    invoke-static {v0, p0, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {v1}, Lcom/honeyspace/common/utils/DeviceType;->access$setDebugLevel$cp(I)V

    goto :goto_1

    :cond_2
    const-string v0, "0x4948"

    invoke-static {v0, p0, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 p0, 0x2

    invoke-static {p0}, Lcom/honeyspace/common/utils/DeviceType;->access$setDebugLevel$cp(I)V

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p0, 0x0

    invoke-static {p0}, Lcom/honeyspace/common/utils/DeviceType;->access$setDebugLevel$cp(I)V

    :cond_4
    :goto_1
    invoke-static {}, Lcom/honeyspace/common/utils/DeviceType;->access$getDebugLevel$cp()I

    move-result p0

    return p0
.end method

.method public final getIS_DEBUG_DEVICE()Z
    .locals 0

    invoke-static {}, Lcom/honeyspace/common/utils/DeviceType;->access$getIS_DEBUG_DEVICE$cp()Z

    move-result p0

    return p0
.end method
