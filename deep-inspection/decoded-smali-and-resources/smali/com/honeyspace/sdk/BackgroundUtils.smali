.class public interface abstract Lcom/honeyspace/sdk/BackgroundUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;,
        Lcom/honeyspace/sdk/BackgroundUtils$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract getHomeUpBlurFactor()F
.end method

.method public abstract getHomeUpDimColor()I
.end method

.method public abstract getHomeUpDimFactor()F
.end method

.method public abstract getSupportCapturedBlur()Z
.end method

.method public abstract isCurveEffectNeeded()Z
.end method

.method public abstract isDimOnly()Z
.end method

.method public abstract isReduceTransparencyEnabled()Z
.end method

.method public abstract takeScreenshot(IIZLandroid/graphics/Rect;IIZIZ)Landroid/graphics/Bitmap;
.end method

.method public abstract updateHomeUpBackgroundBlurData(Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;)V
.end method

.method public abstract updateHomeUpBackgroundDimData(Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;)V
.end method

.method public abstract useDimForBlur(Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;)Z
.end method

.method public abstract useHomeUpBlurFactor(Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;)Z
.end method

.method public abstract useHomeUpDimFactor()Z
.end method
