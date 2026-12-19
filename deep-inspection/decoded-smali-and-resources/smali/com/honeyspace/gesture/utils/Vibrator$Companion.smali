.class public final Lcom/honeyspace/gesture/utils/Vibrator$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/utils/Vibrator;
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
    invoke-direct {p0}, Lcom/honeyspace/gesture/utils/Vibrator$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getSUPPORT_DC_MOTOR_HAPTIC()Z
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/utils/Vibrator;->access$getSUPPORT_DC_MOTOR_HAPTIC$cp()Z

    move-result p0

    return p0
.end method

.method public final getVIBRATION_ATTRS()Landroid/media/AudioAttributes;
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/utils/Vibrator;->access$getVIBRATION_ATTRS$cp()Landroid/media/AudioAttributes;

    move-result-object p0

    return-object p0
.end method

.method public final getVIBRATION_COMMON_V()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/utils/Vibrator;->access$getVIBRATION_COMMON_V$cp()I

    move-result p0

    return p0
.end method

.method public final getVIBRATION_COMMON_W()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/utils/Vibrator;->access$getVIBRATION_COMMON_W$cp()I

    move-result p0

    return p0
.end method

.method public final getVIBRATION_DC_MOTOR()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/utils/Vibrator;->access$getVIBRATION_DC_MOTOR$cp()I

    move-result p0

    return p0
.end method
