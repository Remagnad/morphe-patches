.class public final Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# instance fields
.field public final e:Lmm/j;

.field public h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public final i:I

.field public final j:F

.field public final k:Z

.field public l:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p2, 0x9

    invoke-static {p1, p2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->e:Lmm/j;

    const p2, 0x7f0603d2

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p2

    iput p2, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->i:I

    new-instance p2, Landroid/util/TypedValue;

    invoke-direct {p2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0003

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p2, v2}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    invoke-virtual {p2}, Landroid/util/TypedValue;->getFloat()F

    move-result p2

    iput p2, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->j:F

    invoke-static {p1}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result p1

    if-ne p1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iput-boolean v2, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->k:Z

    return-void
.end method

.method private final getBackgroundUtils()Lcom/honeyspace/sdk/BackgroundUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/BackgroundUtils;

    return-object p0
.end method

.method private final getCellLayoutHorizontalPaddingInScreenGrid()I
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->getViewModel()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J()Landroidx/lifecycle/LiveData;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lha/q;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lha/q;->p:Lha/n;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lha/n;->v:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final getGridCellLayoutHorizontalPadding()I
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->getViewModel()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->l:F

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->getCellLayoutHorizontalPaddingInScreenGrid()I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr v0, p0

    float-to-int p0, v0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public final getBlurProgress()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->l:F

    return p0
.end method

.method public final getViewModel()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final onLayout(ZIIII)V
    .locals 6

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->getViewModel()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p3

    iget-object p3, p3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object p5, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {p3, p5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    const/4 p3, 0x0

    iget-boolean p5, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->k:Z

    if-eqz p5, :cond_0

    move v0, p3

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->getGridCellLayoutHorizontalPadding()I

    move-result v0

    :goto_0
    sub-int/2addr p2, v0

    invoke-virtual {p0, p2}, Landroid/view/View;->setLeft(I)V

    if-eqz p5, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->getGridCellLayoutHorizontalPadding()I

    move-result p3

    :cond_1
    add-int/2addr p4, p3

    invoke-virtual {p0, p4}, Landroid/view/View;->setRight(I)V

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result v5

    move-object v0, p0

    move v1, p1

    invoke-super/range {v0 .. v5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    return-void
.end method

.method public final setBlurProgress(F)V
    .locals 8

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_REALTIME_BLUR()Z

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->i:I

    const/4 v2, 0x0

    const/16 v3, 0xff

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->getBackgroundUtils()Lcom/honeyspace/sdk/BackgroundUtils;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/BackgroundUtils;->isDimOnly()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->getBackgroundUtils()Lcom/honeyspace/sdk/BackgroundUtils;

    move-result-object v0

    const/4 v4, 0x1

    invoke-static {v0, v2, v4, v2}, Lcom/honeyspace/sdk/BackgroundUtils$DefaultImpls;->useDimForBlur$default(Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;ILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Landroid/view/SemBlurInfo$Builder;

    const/4 v4, 0x0

    invoke-direct {v0, v4}, Landroid/view/SemBlurInfo$Builder;-><init>(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f070092

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->getViewModel()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->G()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    if-nez v6, :cond_0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    :cond_0
    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    div-float/2addr v5, v6

    invoke-virtual {v0, v5}, Landroid/view/SemBlurInfo$Builder;->setBackgroundCornerRadius(F)Landroid/view/SemBlurInfo$Builder;

    move-result-object v0

    shr-int/lit8 v5, v1, 0x18

    and-int/2addr v5, v3

    int-to-float v5, v5

    mul-float/2addr v5, p1

    float-to-int v5, v5

    shr-int/lit8 v6, v1, 0x10

    and-int/2addr v6, v3

    shr-int/lit8 v7, v1, 0x8

    and-int/2addr v7, v3

    and-int/2addr v1, v3

    invoke-static {v5, v6, v7, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/SemBlurInfo$Builder;->setBackgroundColor(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/SemBlurInfo$Builder;->setRadius(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object v0

    const-string v1, "Builder(SemBlurInfo.BLUR\u2026            .setRadius(0)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    cmpl-float v1, p1, v1

    if-lez v1, :cond_1

    invoke-virtual {v0}, Landroid/view/SemBlurInfo$Builder;->build()Landroid/view/SemBlurInfo;

    move-result-object v2

    :cond_1
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f0800a1

    invoke-virtual {v0, v4, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.graphics.drawable.GradientDrawable"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Lcom/honeyspace/transition/utils/GraphicsUtils;->INSTANCE:Lcom/honeyspace/transition/utils/GraphicsUtils;

    iget v4, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->j:F

    mul-float/2addr v4, p1

    int-to-float v3, v3

    mul-float/2addr v4, v3

    float-to-int v3, v4

    invoke-virtual {v2, v1, v3}, Lcom/honeyspace/transition/utils/GraphicsUtils;->getColorAlphaBound(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :goto_0
    iput p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->l:F

    return-void
.end method

.method public final setViewModel(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " - visibility:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", alpha:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
