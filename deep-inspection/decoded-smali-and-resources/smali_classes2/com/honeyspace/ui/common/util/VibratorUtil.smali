.class public final Lcom/honeyspace/ui/common/util/VibratorUtil;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;

.field public static final SUPPORTED_VIBRATION_TYPE_A:I = 0x1

.field private static final TYPE_TOUCH:Landroid/os/VibrationEffect$SemMagnitudeType;

.field private static final VIBRATION_DELETE_PAGE:I

.field private static final VIBRATION_DRAG_AND_DROP:I


# instance fields
.field private final audioManagerUtil:Lcom/honeyspace/ui/common/util/AudioManagerUtil;

.field private final context:Landroid/content/Context;

.field private final globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field private final tag:Ljava/lang/String;

.field private final vibrator:Landroid/os/Vibrator;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/util/VibratorUtil;->Companion:Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;

    sget-object v0, Landroid/os/VibrationEffect$SemMagnitudeType;->TYPE_TOUCH:Landroid/os/VibrationEffect$SemMagnitudeType;

    sput-object v0, Lcom/honeyspace/ui/common/util/VibratorUtil;->TYPE_TOUCH:Landroid/os/VibrationEffect$SemMagnitudeType;

    const/16 v0, 0x6c

    invoke-static {v0}, Landroid/view/HapticFeedbackConstants;->semGetVibrationIndex(I)I

    move-result v0

    sput v0, Lcom/honeyspace/ui/common/util/VibratorUtil;->VIBRATION_DRAG_AND_DROP:I

    const/16 v0, 0x1b

    invoke-static {v0}, Landroid/view/HapticFeedbackConstants;->semGetVibrationIndex(I)I

    move-result v0

    sput v0, Lcom/honeyspace/ui/common/util/VibratorUtil;->VIBRATION_DELETE_PAGE:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/util/AudioManagerUtil;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "audioManagerUtil"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/VibratorUtil;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/util/VibratorUtil;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p3, p0, Lcom/honeyspace/ui/common/util/VibratorUtil;->audioManagerUtil:Lcom/honeyspace/ui/common/util/AudioManagerUtil;

    const-string p2, "VibratorUtil"

    iput-object p2, p0, Lcom/honeyspace/ui/common/util/VibratorUtil;->tag:Ljava/lang/String;

    const-string p2, "vibrator"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type android.os.Vibrator"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/os/Vibrator;

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/VibratorUtil;->vibrator:Landroid/os/Vibrator;

    return-void
.end method

.method public static final synthetic access$getTYPE_TOUCH$cp()Landroid/os/VibrationEffect$SemMagnitudeType;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/util/VibratorUtil;->TYPE_TOUCH:Landroid/os/VibrationEffect$SemMagnitudeType;

    return-object v0
.end method

.method public static final synthetic access$getVIBRATION_DELETE_PAGE$cp()I
    .locals 1

    sget v0, Lcom/honeyspace/ui/common/util/VibratorUtil;->VIBRATION_DELETE_PAGE:I

    return v0
.end method

.method public static final synthetic access$getVIBRATION_DRAG_AND_DROP$cp()I
    .locals 1

    sget v0, Lcom/honeyspace/ui/common/util/VibratorUtil;->VIBRATION_DRAG_AND_DROP:I

    return v0
.end method

.method private final isHapticFeedbackEnabled()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/VibratorUtil;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getHAPTIC_FEEDBACK_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_1

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public static synthetic performHapticFeedback$default(Lcom/honeyspace/ui/common/util/VibratorUtil;Landroid/view/View;IILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback(Landroid/view/View;I)V

    return-void
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/VibratorUtil;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isSupportDCMotorHaptic()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/VibratorUtil;->vibrator:Landroid/os/Vibrator;

    invoke-virtual {p0}, Landroid/os/Vibrator;->semGetSupportedVibrationType()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final performHapticFeedback(Landroid/view/View;I)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_HAPTIC_FEEDBACK_ON_DC_MOTOR()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/VibratorUtil;->isSupportDCMotorHaptic()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/VibratorUtil;->isHapticFeedbackEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x64

    invoke-static {p1}, Landroid/view/HapticFeedbackConstants;->semGetVibrationIndex(I)I

    move-result p1

    const/4 v0, -0x1

    sget-object v1, Lcom/honeyspace/ui/common/util/VibratorUtil;->TYPE_TOUCH:Landroid/os/VibrationEffect$SemMagnitudeType;

    invoke-static {p1, v0, v1}, Landroid/os/VibrationEffect;->semCreateWaveform(IILandroid/os/VibrationEffect$SemMagnitudeType;)Landroid/os/VibrationEffect;

    move-result-object p1

    const-string v0, "semCreateWaveform(\n     \u2026E_TOUCH\n                )"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/VibratorUtil;->vibrator:Landroid/os/Vibrator;

    invoke-virtual {v0, p1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p2}, Landroid/view/View;->performHapticFeedback(I)Z

    :cond_1
    :goto_0
    sget p1, Lcom/honeyspace/ui/common/util/VibratorUtil;->VIBRATION_DRAG_AND_DROP:I

    if-ne p2, p1, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/VibratorUtil;->audioManagerUtil:Lcom/honeyspace/ui/common/util/AudioManagerUtil;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/AudioManagerUtil;->playSoundEffectForDragAndDrop()V

    :cond_2
    return-void
.end method
