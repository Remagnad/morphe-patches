.class public final Lcom/honeyspace/ui/common/animation/ItemRemoveAnimationCreator;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final ANI_DURATION_ITEM_REMOVE:J = 0x1c2L

.field public static final INSTANCE:Lcom/honeyspace/ui/common/animation/ItemRemoveAnimationCreator;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/animation/ItemRemoveAnimationCreator;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/animation/ItemRemoveAnimationCreator;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/animation/ItemRemoveAnimationCreator;->INSTANCE:Lcom/honeyspace/ui/common/animation/ItemRemoveAnimationCreator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final getANI_INTERPOLATOR_ITEM_REMOVE()Landroid/view/animation/PathInterpolator;
    .locals 4

    new-instance p0, Landroid/view/animation/PathInterpolator;

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3e6147ae    # 0.22f

    const/high16 v3, 0x3e800000    # 0.25f

    invoke-direct {p0, v2, v3, v0, v1}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    return-object p0
.end method


# virtual methods
.method public final createItemRemoveAnimation(Landroid/view/View;)Landroid/view/animation/AnimationSet;
    .locals 8

    const-string v0, "targetView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/view/animation/ScaleAnimation;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result v6

    mul-float/2addr v6, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v6, v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p1

    mul-float/2addr p1, v7

    div-float v7, p1, v1

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFFF)V

    const-wide/16 v1, 0x1c2

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/animation/ItemRemoveAnimationCreator;->getANI_INTERPOLATOR_ITEM_REMOVE()Landroid/view/animation/PathInterpolator;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    new-instance p1, Landroid/view/animation/AlphaAnimation;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {p1, v3, v4}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    invoke-virtual {p1, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/animation/ItemRemoveAnimationCreator;->getANI_INTERPOLATOR_ITEM_REMOVE()Landroid/view/animation/PathInterpolator;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    new-instance p0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    invoke-virtual {p0, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    invoke-virtual {p0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    return-object p0
.end method
