.class public final Lcom/honeyspace/sdk/HoneyBackground$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/HoneyBackground;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static getDimColor(Lcom/honeyspace/sdk/HoneyBackground;Lcom/honeyspace/sdk/BackgroundUtils;)I
    .locals 0

    const-string p0, "backgroundUtils"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget p0, Lcom/honeyspace/sdk/R$color;->apps_dim_color:I

    return p0
.end method

.method public static getDimFactor(Lcom/honeyspace/sdk/HoneyBackground;Landroid/content/res/Resources;Lcom/honeyspace/sdk/BackgroundUtils;)F
    .locals 0

    const-string p0, "res"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "backgroundUtils"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static getNeedToUpdateDimColor(Lcom/honeyspace/sdk/HoneyBackground;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static getNeedToUpdateProperty(Lcom/honeyspace/sdk/HoneyBackground;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static supportHomeUpBlur(Lcom/honeyspace/sdk/HoneyBackground;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static supportHomeUpDim(Lcom/honeyspace/sdk/HoneyBackground;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
