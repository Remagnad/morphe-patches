.class public final Lcom/honeyspace/sdk/HoneyState$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/HoneyState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static getDimColor(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/BackgroundUtils;)I
    .locals 1

    const-string v0, "backgroundUtils"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/HoneyBackground$DefaultImpls;->getDimColor(Lcom/honeyspace/sdk/HoneyBackground;Lcom/honeyspace/sdk/BackgroundUtils;)I

    move-result p0

    return p0
.end method

.method public static getDimFactor(Lcom/honeyspace/sdk/HoneyState;Landroid/content/res/Resources;Lcom/honeyspace/sdk/BackgroundUtils;)F
    .locals 1

    const-string v0, "res"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backgroundUtils"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1, p2}, Lcom/honeyspace/sdk/HoneyBackground$DefaultImpls;->getDimFactor(Lcom/honeyspace/sdk/HoneyBackground;Landroid/content/res/Resources;Lcom/honeyspace/sdk/BackgroundUtils;)F

    move-result p0

    return p0
.end method

.method public static getNeedToUpdateDimColor(Lcom/honeyspace/sdk/HoneyState;)Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyBackground$DefaultImpls;->getNeedToUpdateDimColor(Lcom/honeyspace/sdk/HoneyBackground;)Z

    move-result p0

    return p0
.end method

.method public static getNeedToUpdateProperty(Lcom/honeyspace/sdk/HoneyState;)Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyBackground$DefaultImpls;->getNeedToUpdateProperty(Lcom/honeyspace/sdk/HoneyBackground;)Z

    move-result p0

    return p0
.end method

.method public static supportHomeUpBlur(Lcom/honeyspace/sdk/HoneyState;)Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyBackground$DefaultImpls;->supportHomeUpBlur(Lcom/honeyspace/sdk/HoneyBackground;)Z

    move-result p0

    return p0
.end method

.method public static supportHomeUpDim(Lcom/honeyspace/sdk/HoneyState;)Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyBackground$DefaultImpls;->supportHomeUpDim(Lcom/honeyspace/sdk/HoneyBackground;)Z

    move-result p0

    return p0
.end method
