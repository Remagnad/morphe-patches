.class public final Lcom/honeyspace/transition/anim/Interpolators;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/transition/anim/Interpolators;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/transition/anim/Interpolators;

    invoke-direct {v0}, Lcom/honeyspace/transition/anim/Interpolators;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/anim/Interpolators;->INSTANCE:Lcom/honeyspace/transition/anim/Interpolators;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(F)F
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/anim/Interpolators;->clampToProgress$lambda$0(F)F

    move-result p0

    return p0
.end method

.method public static synthetic b(Landroid/view/animation/Interpolator;FFF)F
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/transition/anim/Interpolators;->clampToProgress$lambda$1(Landroid/view/animation/Interpolator;FFF)F

    move-result p0

    return p0
.end method

.method private final clampToProgress(Landroid/view/animation/Interpolator;FFF)F
    .locals 5

    cmpg-float p0, p2, p3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p0, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    cmpg-float v2, p2, p4

    if-nez v2, :cond_1

    move v2, v0

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    if-eqz v2, :cond_4

    cmpg-float p0, p2, v4

    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_2
    if-eqz v0, :cond_3

    move v3, v4

    :cond_3
    return v3

    :cond_4
    if-gez p0, :cond_5

    return v4

    :cond_5
    cmpl-float p0, p2, p4

    if-lez p0, :cond_6

    goto :goto_3

    :cond_6
    sub-float/2addr p2, p3

    sub-float/2addr p4, p3

    div-float/2addr p2, p4

    .line 3
    invoke-interface {p1, p2}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result v3

    :goto_3
    return v3
.end method

.method private static final clampToProgress$lambda$0(F)F
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method private static final clampToProgress$lambda$1(Landroid/view/animation/Interpolator;FFF)F
    .locals 1

    const-string v0, "$interpolator"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/transition/anim/Interpolators;->INSTANCE:Lcom/honeyspace/transition/anim/Interpolators;

    invoke-direct {v0, p0, p3, p1, p2}, Lcom/honeyspace/transition/anim/Interpolators;->clampToProgress(Landroid/view/animation/Interpolator;FFF)F

    move-result p0

    return p0
.end method


# virtual methods
.method public final clampToProgress(Landroid/view/animation/Interpolator;FF)Landroid/view/animation/Interpolator;
    .locals 0

    const-string p0, "interpolator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    cmpg-float p0, p3, p2

    if-gez p0, :cond_0

    .line 1
    new-instance p0, Lr8/a;

    const/4 p1, 0x5

    invoke-direct {p0, p1}, Lr8/a;-><init>(I)V

    goto :goto_0

    .line 2
    :cond_0
    new-instance p0, Lcom/honeyspace/transition/anim/b;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/transition/anim/b;-><init>(Landroid/view/animation/Interpolator;FF)V

    :goto_0
    return-object p0
.end method
