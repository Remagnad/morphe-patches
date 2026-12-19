.class public interface abstract Lcom/honeyspace/sdk/BackgroundManager;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/BackgroundManager$DefaultImpls;,
        Lcom/honeyspace/sdk/BackgroundManager$PropertyType;
    }
.end annotation


# virtual methods
.method public abstract addViews(Landroid/content/Context;Landroid/view/ViewGroup;Landroidx/lifecycle/Lifecycle;)V
.end method

.method public abstract addWallpaperView(Landroid/content/Context;Landroid/view/ViewGroup;Landroidx/lifecycle/Lifecycle;)V
.end method

.method public abstract checkAndUpdateBackgroundEffect(Landroid/content/res/Resources;ILcom/honeyspace/sdk/HoneyBackground;Z)V
.end method

.method public abstract forceUpdateLastProperty(ILcom/honeyspace/sdk/BackgroundManager$PropertyType;F)V
.end method

.method public abstract getBlurFactor(Lcom/honeyspace/sdk/HoneyState;)F
.end method

.method public abstract getCapturedBlurBitmap(Landroid/graphics/Rect;)Landroid/graphics/Bitmap;
.end method

.method public abstract onConfigurationChanged(Landroid/content/res/Resources;Landroid/content/Context;)V
.end method

.method public abstract setProgress(Landroid/content/res/Resources;Lcom/honeyspace/sdk/HoneyBackground;FIZ)V
.end method

.method public abstract updateEffectByReduceTransparency()V
.end method

.method public abstract updateLastBackgroundEffect(I)V
.end method

.method public abstract updateProperties(ILcom/honeyspace/sdk/HoneyBackground;ZZ)V
.end method

.method public abstract useHomeUpDimOrBlurFactor()Z
.end method

.method public abstract wallpaperShowAndFadeout(Landroid/content/Context;Landroid/graphics/Bitmap;)V
.end method
