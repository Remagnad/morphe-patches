.class public interface abstract Lcom/honeyspace/sdk/HoneyBackground;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/HoneyBackground$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract getBlurFactor(Lcom/honeyspace/sdk/BackgroundUtils;)F
.end method

.method public abstract getCapturedBlurFactor()F
.end method

.method public abstract getDimColor(Lcom/honeyspace/sdk/BackgroundUtils;)I
.end method

.method public abstract getDimColorResourceId(Lcom/honeyspace/sdk/BackgroundUtils;)I
.end method

.method public abstract getDimFactor(Landroid/content/res/Resources;Lcom/honeyspace/sdk/BackgroundUtils;)F
.end method

.method public abstract getMaxY(Landroid/content/res/Resources;Lcom/honeyspace/sdk/BackgroundUtils;)F
.end method

.method public abstract getNeedToUpdateDimColor()Z
.end method

.method public abstract getNeedToUpdateProperty()Z
.end method

.method public abstract supportHomeUpBlur()Z
.end method

.method public abstract supportHomeUpDim()Z
.end method
