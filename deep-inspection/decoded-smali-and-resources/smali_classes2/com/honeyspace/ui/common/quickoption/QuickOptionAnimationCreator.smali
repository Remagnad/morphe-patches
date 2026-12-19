.class public final Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final INITIAL_ALPHA:F = 0.0f

.field private static final INITIAL_SCALE:F = 0.8f

.field public static final INSTANCE:Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;

.field private static final POPUP_ALPHA_ANIM_DURATION_MS:I = 0xc8

.field private static final POPUP_SCALE_CLOSE_ANIM_DURATION_MS:I = 0xc8

.field private static final POPUP_SCALE_OPEN_ANIM_DURATION_MS:I = 0x15e

.field private static final SCALE_ANIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private static final SCALE_PROPERTY:Landroid/util/FloatProperty;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/FloatProperty<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e6147ae    # 0.22f

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->SCALE_ANIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator$SCALE_PROPERTY$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator$SCALE_PROPERTY$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->SCALE_PROPERTY:Landroid/util/FloatProperty;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final createAnimationSet(Landroid/animation/ObjectAnimator;Landroid/animation/ObjectAnimator;)Landroid/animation/AnimatorSet;
    .locals 2

    new-instance p0, Landroid/animation/AnimatorSet;

    invoke-direct {p0}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [Landroid/animation/Animator;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    invoke-virtual {p0, v0}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    return-object p0
.end method

.method private final createCloseAlphaAnimation(Landroid/view/View;)Landroid/animation/ObjectAnimator;
    .locals 3

    sget-object p0, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v0, 0x1

    new-array v0, v0, [F

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v0, v1

    invoke-static {p1, p0, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0xc8

    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    sget-object p1, La5/a;->a:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {p0, p1}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-object p0
.end method

.method private final createCloseScaleAnimation(Landroid/view/View;)Landroid/animation/ObjectAnimator;
    .locals 3

    sget-object p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->SCALE_PROPERTY:Landroid/util/FloatProperty;

    const/4 v0, 0x1

    new-array v0, v0, [F

    const/4 v1, 0x0

    const v2, 0x3f4ccccd    # 0.8f

    aput v2, v0, v1

    invoke-static {p1, p0, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0xc8

    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    sget-object p1, La5/a;->a:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {p0, p1}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-object p0
.end method

.method private final createOpenAlphaAnimation(Landroid/view/View;)Landroid/animation/ObjectAnimator;
    .locals 2

    sget-object p0, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {p1, p0, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0xc8

    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    sget-object p1, La5/a;->a:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {p0, p1}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-object p0

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final createOpenScaleAnimation(Landroid/view/View;)Landroid/animation/ObjectAnimator;
    .locals 2

    sget-object p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->SCALE_PROPERTY:Landroid/util/FloatProperty;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {p1, p0, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0x15e

    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    sget-object p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->SCALE_ANIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

    invoke-virtual {p0, p1}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-object p0

    nop

    :array_0
    .array-data 4
        0x3f4ccccd    # 0.8f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public final createCloseAnimation(Landroid/view/View;)Landroid/animation/AnimatorSet;
    .locals 1

    const-string v0, "target"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->createCloseAlphaAnimation(Landroid/view/View;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->createCloseScaleAnimation(Landroid/view/View;)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->createAnimationSet(Landroid/animation/ObjectAnimator;Landroid/animation/ObjectAnimator;)Landroid/animation/AnimatorSet;

    move-result-object p0

    return-object p0
.end method

.method public final createOpenAnimation(Landroid/view/View;)Landroid/animation/AnimatorSet;
    .locals 1

    const-string v0, "target"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->createOpenAlphaAnimation(Landroid/view/View;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->createOpenScaleAnimation(Landroid/view/View;)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->createAnimationSet(Landroid/animation/ObjectAnimator;Landroid/animation/ObjectAnimator;)Landroid/animation/AnimatorSet;

    move-result-object p0

    return-object p0
.end method
