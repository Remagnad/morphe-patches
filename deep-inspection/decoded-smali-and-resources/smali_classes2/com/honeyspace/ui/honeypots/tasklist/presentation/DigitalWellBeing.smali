.class public final Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;
.super Landroid/widget/TextView;
.source "SourceFile"


# instance fields
.field public e:F

.field public final h:F

.field public final i:F

.field public final j:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Lhc/c;

    const/16 p2, 0x12

    invoke-direct {p1, p2, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;->j:Lmm/j;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneRadius()F

    move-result p2

    iput p2, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;->h:F

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/shared/system/QuickStepContract;->getWindowCornerRadius(Landroid/content/Context;)F

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneScale()Landroid/graphics/PointF;

    move-result-object p1

    iget p1, p1, Landroid/graphics/PointF;->x:F

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;->i:F

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;->setCornerRadius(F)V

    new-instance p1, Landroidx/compose/ui/platform/m;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroidx/compose/ui/platform/m;-><init>(I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setClipToOutline(Z)V

    return-void
.end method

.method private final getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;->j:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    return-object p0
.end method


# virtual methods
.method public final getCornerRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;->e:F

    return p0
.end method

.method public final getFullCornerRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;->i:F

    return p0
.end method

.method public final getShrinkCornerRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;->h:F

    return p0
.end method

.method public final setCornerRadius(F)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.graphics.drawable.GradientDrawable"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;->e:F

    return-void
.end method
