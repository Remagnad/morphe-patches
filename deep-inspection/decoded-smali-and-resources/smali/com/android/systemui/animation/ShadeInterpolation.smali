.class public final Lcom/android/systemui/animation/ShadeInterpolation;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/android/systemui/animation/ShadeInterpolation;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/android/systemui/animation/ShadeInterpolation;

    invoke-direct {v0}, Lcom/android/systemui/animation/ShadeInterpolation;-><init>()V

    sput-object v0, Lcom/android/systemui/animation/ShadeInterpolation;->INSTANCE:Lcom/android/systemui/animation/ShadeInterpolation;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final getContentAlpha(F)F
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    const v1, 0x3e99999a    # 0.3f

    const/4 v2, 0x0

    .line 2
    invoke-static {v2, v0, v1, v0, p0}, Landroid/util/MathUtils;->constrainedMap(FFFFF)F

    move-result p0

    .line 3
    sget-object v0, Lcom/android/systemui/animation/ShadeInterpolation;->INSTANCE:Lcom/android/systemui/animation/ShadeInterpolation;

    invoke-direct {v0, p0}, Lcom/android/systemui/animation/ShadeInterpolation;->interpolateEaseInOut(F)F

    move-result p0

    return p0
.end method

.method public static final getContentAlpha(FIIF)F
    .locals 4

    .line 1
    const/16 v0, 0x9

    if-le v0, p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    const/16 v0, 0x14

    if-le v0, p2, :cond_1

    goto :goto_1

    :cond_1
    move p2, v0

    :goto_1
    const v0, 0x3f733333    # 0.95f

    sub-float v1, v0, p3

    int-to-float v2, p2

    div-float/2addr v1, v2

    int-to-float v2, p1

    mul-float/2addr v2, v1

    add-float/2addr v2, p3

    cmpl-float p3, v0, v2

    if-lez p3, :cond_2

    move v0, v2

    :cond_2
    sub-int/2addr p2, p1

    const/4 p1, 0x1

    sub-int/2addr p2, p1

    int-to-float p2, p2

    const p3, 0x3ba3d70a    # 0.005f

    mul-float/2addr p2, p3

    const p3, 0x3d3851ec    # 0.045f

    cmpl-float v1, p3, p2

    if-lez v1, :cond_3

    goto :goto_2

    :cond_3
    move p2, p3

    :goto_2
    int-to-float p3, p1

    sub-float v1, p3, v0

    sub-float/2addr v1, p2

    cmpg-float v2, p0, v0

    const/4 v3, 0x0

    if-gez v2, :cond_4

    goto :goto_5

    :cond_4
    sub-float/2addr p3, p2

    cmpl-float p3, p0, p3

    const/high16 v2, 0x3f800000    # 1.0f

    if-lez p3, :cond_5

    :goto_3
    move v3, v2

    goto :goto_5

    :cond_5
    cmpg-float p3, p0, v2

    if-nez p3, :cond_6

    goto :goto_4

    :cond_6
    const/4 p1, 0x0

    :goto_4
    if-eqz p1, :cond_7

    cmpg-float p1, p2, v3

    if-gez p1, :cond_7

    goto :goto_3

    :cond_7
    sub-float/2addr p0, v0

    div-float v3, p0, v1

    :goto_5
    return v3
.end method

.method public static final getNotificationScrimAlpha(F)F
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    invoke-static {v2, v0, v2, v1, p0}, Landroid/util/MathUtils;->constrainedMap(FFFFF)F

    move-result p0

    sget-object v0, Lcom/android/systemui/animation/ShadeInterpolation;->INSTANCE:Lcom/android/systemui/animation/ShadeInterpolation;

    invoke-direct {v0, p0}, Lcom/android/systemui/animation/ShadeInterpolation;->interpolateEaseInOut(F)F

    move-result p0

    return p0
.end method

.method private final interpolateEaseInOut(F)F
    .locals 4

    const p0, 0x3f99999a    # 1.2f

    mul-float/2addr p1, p0

    const p0, 0x3e4ccccd    # 0.2f

    sub-float/2addr p1, p0

    const/4 p0, 0x0

    cmpg-float v0, p1, p0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 p0, 0x3f800000    # 1.0f

    sub-float p1, p0, p1

    float-to-double v0, p0

    const/high16 p0, 0x3f000000    # 0.5f

    float-to-double v2, p0

    const p0, 0x40490fd0

    mul-float/2addr p0, p1

    mul-float/2addr p0, p1

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    sub-double p0, v0, p0

    mul-double/2addr p0, v2

    sub-double/2addr v0, p0

    double-to-float p0, v0

    :goto_0
    return p0
.end method
