.class public abstract Lcom/honeyspace/sdk/FinderScreen;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/HoneyState;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/FinderScreen$Normal;
    }
.end annotation


# instance fields
.field private final capturedBlurFactor:F

.field private final name:Lcom/honeyspace/sdk/HoneyScreen$Name;


# direct methods
.method private constructor <init>(Lcom/honeyspace/sdk/HoneyScreen$Name;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/sdk/FinderScreen;->name:Lcom/honeyspace/sdk/HoneyScreen$Name;

    const/high16 p1, 0x40000000    # 2.0f

    .line 3
    iput p1, p0, Lcom/honeyspace/sdk/FinderScreen;->capturedBlurFactor:F

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/HoneyScreen$Name;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 4
    sget-object p1, Lcom/honeyspace/sdk/HoneyScreen$Name;->FINDER:Lcom/honeyspace/sdk/HoneyScreen$Name;

    :cond_0
    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/sdk/FinderScreen;-><init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lkotlin/jvm/internal/f;)V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/honeyspace/sdk/FinderScreen;-><init>(Lcom/honeyspace/sdk/HoneyScreen$Name;)V

    return-void
.end method


# virtual methods
.method public getBlurFactor(Lcom/honeyspace/sdk/BackgroundUtils;)F
    .locals 1

    const-string p0, "backgroundUtils"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    const/4 v0, 0x1

    invoke-static {p1, p0, v0, p0}, Lcom/honeyspace/sdk/BackgroundUtils$DefaultImpls;->useHomeUpBlurFactor$default(Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;ILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/high16 p0, 0x40000000    # 2.0f

    :goto_0
    return p0
.end method

.method public getCapturedBlurFactor()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/FinderScreen;->capturedBlurFactor:F

    return p0
.end method

.method public getDimColor(Lcom/honeyspace/sdk/BackgroundUtils;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/HoneyState$DefaultImpls;->getDimColor(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/BackgroundUtils;)I

    move-result p0

    return p0
.end method

.method public getDimColorResourceId(Lcom/honeyspace/sdk/BackgroundUtils;)I
    .locals 0

    const-string p0, "backgroundUtils"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget p0, Lcom/honeyspace/sdk/R$color;->apps_dim_color:I

    return p0
.end method

.method public getDimFactor(Landroid/content/res/Resources;Lcom/honeyspace/sdk/BackgroundUtils;)F
    .locals 0

    const-string p0, "res"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "backgroundUtils"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Lcom/honeyspace/sdk/BackgroundUtils;->isCurveEffectNeeded()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :cond_0
    invoke-interface {p2}, Lcom/honeyspace/sdk/BackgroundUtils;->isDimOnly()Z

    move-result p0

    const/high16 p2, 0x42c80000    # 100.0f

    if-eqz p0, :cond_1

    sget p0, Lcom/honeyspace/sdk/R$integer;->config_appsBgDarkenDimOnly:I

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    goto :goto_0

    :cond_1
    sget p0, Lcom/honeyspace/sdk/R$integer;->config_appsBgDarken:I

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    :goto_0
    int-to-float p0, p0

    div-float/2addr p0, p2

    :goto_1
    return p0
.end method

.method public getMaxY(Landroid/content/res/Resources;Lcom/honeyspace/sdk/BackgroundUtils;)F
    .locals 0

    const-string p0, "res"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "backgroundUtils"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/AppScreen;->getMaxY(Landroid/content/res/Resources;Lcom/honeyspace/sdk/BackgroundUtils;)F

    move-result p0

    return p0
.end method

.method public final getName()Lcom/honeyspace/sdk/HoneyScreen$Name;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/FinderScreen;->name:Lcom/honeyspace/sdk/HoneyScreen$Name;

    return-object p0
.end method

.method public getNeedToUpdateDimColor()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyState$DefaultImpls;->getNeedToUpdateDimColor(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result p0

    return p0
.end method

.method public getNeedToUpdateProperty()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyState$DefaultImpls;->getNeedToUpdateProperty(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result p0

    return p0
.end method

.method public getScreenName()Lcom/honeyspace/sdk/HoneyScreen$Name;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/FinderScreen;->name:Lcom/honeyspace/sdk/HoneyScreen$Name;

    return-object p0
.end method

.method public supportHomeUpBlur()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyState$DefaultImpls;->supportHomeUpBlur(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result p0

    return p0
.end method

.method public supportHomeUpDim()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyState$DefaultImpls;->supportHomeUpDim(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result p0

    return p0
.end method
