.class public final Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/util/VibratorUtil;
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
    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getTYPE_TOUCH()Landroid/os/VibrationEffect$SemMagnitudeType;
    .locals 0

    invoke-static {}, Lcom/honeyspace/ui/common/util/VibratorUtil;->access$getTYPE_TOUCH$cp()Landroid/os/VibrationEffect$SemMagnitudeType;

    move-result-object p0

    return-object p0
.end method

.method public final getVIBRATION_DELETE_PAGE()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/ui/common/util/VibratorUtil;->access$getVIBRATION_DELETE_PAGE$cp()I

    move-result p0

    return p0
.end method

.method public final getVIBRATION_DRAG_AND_DROP()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/ui/common/util/VibratorUtil;->access$getVIBRATION_DRAG_AND_DROP$cp()I

    move-result p0

    return p0
.end method
