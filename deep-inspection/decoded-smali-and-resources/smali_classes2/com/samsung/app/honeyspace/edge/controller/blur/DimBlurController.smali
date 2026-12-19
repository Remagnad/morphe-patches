.class public Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;
.super Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;
.source "SourceFile"


# static fields
.field private static final DIM_AMOUNT:F = 0.88f

.field private static FULL_ONLY_DIM_AMOUNT:F = 0.0f

.field private static final NIGHT_MODE_DIM_AMOUNT:F = 0.9f

.field private static PARTIAL_ONLY_DIM_AMOUNT:F = 0.0f

.field private static final REDUCE_TRANSPARENCY_DIM_AMOUNT:F = 1.0f


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;->setDimAmount(Landroid/content/Context;)V

    return-void
.end method

.method private setDimAmount(Landroid/content/Context;)V
    .locals 2

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "accessibility_reduce_transparency"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    move v1, v0

    :cond_0
    const p0, 0x3f666666    # 0.9f

    const v0, 0x3f6147ae    # 0.88f

    if-eqz v1, :cond_2

    const/high16 v1, 0x3f800000    # 1.0f

    sput v1, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;->PARTIAL_ONLY_DIM_AMOUNT:F

    invoke-static {p1}, Lhk/y;->l(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    sput p0, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;->FULL_ONLY_DIM_AMOUNT:F

    goto :goto_0

    :cond_1
    sput v0, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;->FULL_ONLY_DIM_AMOUNT:F

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lhk/y;->l(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_3

    sput p0, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;->PARTIAL_ONLY_DIM_AMOUNT:F

    sput p0, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;->FULL_ONLY_DIM_AMOUNT:F

    goto :goto_0

    :cond_3
    sput v0, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;->PARTIAL_ONLY_DIM_AMOUNT:F

    sput v0, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;->FULL_ONLY_DIM_AMOUNT:F

    :goto_0
    return-void
.end method


# virtual methods
.method public getDimAmount()F
    .locals 0

    sget p0, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;->FULL_ONLY_DIM_AMOUNT:F

    return p0
.end method

.method public getDimColor(Landroid/content/Context;)I
    .locals 1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f06007c

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getProgressDim(F)I
    .locals 0

    invoke-super {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->getProgressDim(F)I

    move-result p0

    return p0
.end method

.method public initPartialBlurView(Lcl/d;)V
    .locals 1

    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object v0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mDimColor:I

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public onConfigurationChanged()V
    .locals 0

    return-void
.end method

.method public bridge synthetic onNightModeChanged()V
    .locals 0

    invoke-super {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->onNightModeChanged()V

    return-void
.end method

.method public removeFullBlurBg(Landroid/view/View;)V
    .locals 0

    const/16 p0, 0x8

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setFullBlurAlpha(Landroid/view/View;Landroid/view/View;F)V
    .locals 1

    invoke-virtual {p1, p3}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0, p3}, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;->getProgressDim(F)I

    move-result p2

    iget p3, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mDimColor:I

    invoke-static {p3}, Landroid/graphics/Color;->red(I)I

    move-result p3

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mDimColor:I

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mDimColor:I

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p2, p3, v0, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method public setFullBlurBg(Landroid/view/View;)V
    .locals 0

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setPartialBlurAlpha(Lcl/d;F)V
    .locals 1

    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object v0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mDimColor:I

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object p0

    sget p1, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;->PARTIAL_ONLY_DIM_AMOUNT:F

    mul-float/2addr p2, p1

    invoke-virtual {p0, p2}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public setPartialBlurBg(Lcl/d;Z)V
    .locals 0

    return-void
.end method

.method public updateBlurBackground(Landroid/view/View;Landroid/view/View;Z)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object p0

    invoke-virtual {p0, p3}, Lwk/i;->u(Z)V

    return-void
.end method
