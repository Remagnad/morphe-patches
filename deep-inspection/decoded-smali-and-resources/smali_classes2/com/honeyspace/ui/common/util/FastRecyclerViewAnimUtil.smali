.class public final Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final HINT_PAGE_ANIMATION_DURATION_MS:J = 0xc8L

.field public static final INSTANCE:Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;

.field private static final OVERSCROLL_DAMP_FACTOR:F = 0.07f

.field private static final SCROLL:Landroid/view/animation/Interpolator;

.field private static final SINE_IN_OUT_60:Landroid/view/animation/PathInterpolator;

.field private static final SINE_IN_OUT_70:Landroid/view/animation/PathInterpolator;

.field public static final TRANSITION_BOUNCE_MIN_ALPHA:F = 0.7f

.field public static final TRANSITION_BOUNCE_MIN_SCALE:F = 0.96f


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ea8f5c3    # 0.33f

    const/4 v2, 0x0

    const v3, 0x3e99999a    # 0.3f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->SINE_IN_OUT_70:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v3, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->SINE_IN_OUT_60:Landroid/view/animation/PathInterpolator;

    new-instance v0, Lr8/a;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lr8/a;-><init>(I)V

    sput-object v0, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->SCROLL:Landroid/view/animation/Interpolator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final SCROLL$lambda$0(F)F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p0, v0

    mul-float v0, p0, p0

    mul-float/2addr v0, p0

    mul-float/2addr v0, p0

    mul-float/2addr v0, p0

    const/4 p0, 0x1

    int-to-float p0, p0

    add-float/2addr v0, p0

    return v0
.end method

.method public static synthetic a(F)F
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->SCROLL$lambda$0(F)F

    move-result p0

    return p0
.end method

.method private final overScrollInfluenceCurve(F)F
    .locals 1

    const/high16 p0, 0x3f800000    # 1.0f

    sub-float/2addr p1, p0

    mul-float v0, p1, p1

    mul-float/2addr v0, p1

    add-float/2addr v0, p0

    return v0
.end method


# virtual methods
.method public final boundToRange(III)I
    .locals 0

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public final getSCROLL()Landroid/view/animation/Interpolator;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->SCROLL:Landroid/view/animation/Interpolator;

    return-object p0
.end method

.method public final getSINE_IN_OUT_60()Landroid/view/animation/PathInterpolator;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->SINE_IN_OUT_60:Landroid/view/animation/PathInterpolator;

    return-object p0
.end method

.method public final getSINE_IN_OUT_70()Landroid/view/animation/PathInterpolator;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->SINE_IN_OUT_70:Landroid/view/animation/PathInterpolator;

    return-object p0
.end method

.method public final maxOverScroll()F
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    div-float v1, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->overScrollInfluenceCurve(F)F

    move-result p0

    mul-float/2addr v1, p0

    const p0, 0x3d8f5c29    # 0.07f

    mul-float/2addr v1, p0

    return v1
.end method
