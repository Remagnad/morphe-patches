.class public final Lcom/honeyspace/ui/common/util/InterpolatorUtil;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;,
        Lcom/honeyspace/ui/common/util/InterpolatorUtil$EnterTransitionInterpolator;,
        Lcom/honeyspace/ui/common/util/InterpolatorUtil$ExitTransitionInterpolator;
    }
.end annotation


# static fields
.field private static final ACCEL_2_INTERPOLATOR:Landroid/view/animation/AccelerateInterpolator;

.field public static final Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

.field private static final DEACCEL_2_INTERPOLATOR:Landroid/view/animation/DecelerateInterpolator;

.field private static final LINEAR_INTERPOLATOR:Landroid/view/animation/LinearInterpolator;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    sput-object v0, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->ACCEL_2_INTERPOLATOR:Landroid/view/animation/AccelerateInterpolator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    sput-object v0, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->DEACCEL_2_INTERPOLATOR:Landroid/view/animation/DecelerateInterpolator;

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->LINEAR_INTERPOLATOR:Landroid/view/animation/LinearInterpolator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getACCEL_2_INTERPOLATOR$cp()Landroid/view/animation/AccelerateInterpolator;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->ACCEL_2_INTERPOLATOR:Landroid/view/animation/AccelerateInterpolator;

    return-object v0
.end method

.method public static final synthetic access$getDEACCEL_2_INTERPOLATOR$cp()Landroid/view/animation/DecelerateInterpolator;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->DEACCEL_2_INTERPOLATOR:Landroid/view/animation/DecelerateInterpolator;

    return-object v0
.end method

.method public static final synthetic access$getLINEAR_INTERPOLATOR$cp()Landroid/view/animation/LinearInterpolator;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->LINEAR_INTERPOLATOR:Landroid/view/animation/LinearInterpolator;

    return-object v0
.end method
