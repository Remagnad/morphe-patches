.class public final Lre/d;
.super Lre/a;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lre/a;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static b(FF)F
    .locals 1

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    const/high16 p0, 0x3f000000    # 0.5f

    goto :goto_1

    :cond_1
    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    div-float/2addr p0, p1

    :goto_1
    return p0
.end method


# virtual methods
.method public final a(Landroid/view/View;F)F
    .locals 16

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v3, v0, Landroid/view/View;

    if-eqz v3, :cond_1

    check-cast v0, Landroid/view/View;

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    :cond_2
    int-to-float v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLeft()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getRight()I

    move-result v4

    add-int/2addr v4, v3

    int-to-float v3, v4

    div-float/2addr v3, v1

    add-float v3, v3, p2

    if-eqz v2, :cond_3

    const/4 v1, 0x2

    int-to-float v1, v1

    mul-float/2addr v1, v0

    sub-float v3, v1, v3

    :cond_3
    const/4 v1, 0x3

    const/4 v4, 0x0

    invoke-static {v1, v4, v0, v2}, Lme/b;->a(IFFZ)F

    move-result v1

    invoke-static {v1, v0}, Lre/d;->b(FF)F

    move-result v1

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v8, v5, v1

    const/4 v1, -0x2

    invoke-static {v1, v4, v0, v2}, Lme/b;->a(IFFZ)F

    move-result v1

    invoke-static {v1, v0}, Lre/d;->b(FF)F

    move-result v1

    add-float v12, v1, v5

    invoke-static {v3, v0}, Lre/d;->b(FF)F

    move-result v1

    cmpl-float v0, v3, v0

    if-lez v0, :cond_4

    sget-object v9, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    add-float v10, v1, v5

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const v14, 0x3fd9999a    # 1.7f

    sget-object v0, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getLINEAR_INTERPOLATOR()Landroid/view/animation/LinearInterpolator;

    move-result-object v15

    invoke-virtual/range {v9 .. v15}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result v0

    goto :goto_2

    :cond_4
    sget-object v6, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    sub-float v7, v5, v1

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    sget-object v0, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getLINEAR_INTERPOLATOR()Landroid/view/animation/LinearInterpolator;

    move-result-object v12

    invoke-virtual/range {v6 .. v12}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result v0

    :goto_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getElevation()F

    move-result v1

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTranslationZ()F

    move-result v2

    add-float/2addr v2, v1

    const v1, 0x3f333333    # 0.7f

    mul-float/2addr v0, v1

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v1

    add-float/2addr v2, v0

    return v2
.end method
