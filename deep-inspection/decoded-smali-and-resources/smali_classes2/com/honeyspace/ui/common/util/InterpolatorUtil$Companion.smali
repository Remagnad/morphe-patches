.class public final Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/util/InterpolatorUtil;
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
    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getACCEL_2_INTERPOLATOR()Landroid/view/animation/AccelerateInterpolator;
    .locals 0

    invoke-static {}, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->access$getACCEL_2_INTERPOLATOR$cp()Landroid/view/animation/AccelerateInterpolator;

    move-result-object p0

    return-object p0
.end method

.method public final getDEACCEL_2_INTERPOLATOR()Landroid/view/animation/DecelerateInterpolator;
    .locals 0

    invoke-static {}, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->access$getDEACCEL_2_INTERPOLATOR$cp()Landroid/view/animation/DecelerateInterpolator;

    move-result-object p0

    return-object p0
.end method

.method public final getLINEAR_INTERPOLATOR()Landroid/view/animation/LinearInterpolator;
    .locals 0

    invoke-static {}, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->access$getLINEAR_INTERPOLATOR$cp()Landroid/view/animation/LinearInterpolator;

    move-result-object p0

    return-object p0
.end method
