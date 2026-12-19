.class abstract Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field protected static final BLUR_DIM_AMOUNT:F = 125.0f

.field protected static final DIM_AMOUNT:F = 0.6f


# instance fields
.field protected final mContext:Landroid/content/Context;

.field protected mDimColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->getDimColor(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mDimColor:I

    return-void
.end method


# virtual methods
.method public abstract getDimAmount()F
.end method

.method public abstract getDimColor(Landroid/content/Context;)I
.end method

.method public getProgressDim(F)I
    .locals 1

    const/high16 v0, 0x437f0000    # 255.0f

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->getDimAmount()F

    move-result p0

    mul-float/2addr p0, v0

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    mul-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public abstract initPartialBlurView(Lcl/d;)V
.end method

.method public abstract onConfigurationChanged()V
.end method

.method public onNightModeChanged()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->getDimColor(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mDimColor:I

    return-void
.end method

.method public abstract removeFullBlurBg(Landroid/view/View;)V
.end method

.method public abstract setFullBlurAlpha(Landroid/view/View;Landroid/view/View;F)V
.end method

.method public abstract setFullBlurBg(Landroid/view/View;)V
.end method

.method public abstract setPartialBlurAlpha(Lcl/d;F)V
.end method

.method public abstract setPartialBlurBg(Lcl/d;Z)V
.end method

.method public abstract updateBlurBackground(Landroid/view/View;Landroid/view/View;Z)V
.end method
