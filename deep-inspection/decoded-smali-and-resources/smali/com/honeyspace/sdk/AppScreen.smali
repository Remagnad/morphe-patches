.class public abstract Lcom/honeyspace/sdk/AppScreen;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/HoneyState;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/AppScreen$AddWidget;,
        Lcom/honeyspace/sdk/AppScreen$AddWidgetFolder;,
        Lcom/honeyspace/sdk/AppScreen$AddWidgetPopupFolder;,
        Lcom/honeyspace/sdk/AppScreen$CleanUp;,
        Lcom/honeyspace/sdk/AppScreen$Drag;,
        Lcom/honeyspace/sdk/AppScreen$FolderSelect;,
        Lcom/honeyspace/sdk/AppScreen$Grid;,
        Lcom/honeyspace/sdk/AppScreen$Normal;,
        Lcom/honeyspace/sdk/AppScreen$OpenFolder;,
        Lcom/honeyspace/sdk/AppScreen$OpenPopupFolder;,
        Lcom/honeyspace/sdk/AppScreen$PopupFolderSelect;,
        Lcom/honeyspace/sdk/AppScreen$Select;
    }
.end annotation


# instance fields
.field private final capturedBlurFactor:F

.field private final name:Lcom/honeyspace/sdk/HoneyScreen$Name;

.field private final reapplyState:Lcom/honeyspace/sdk/HoneyState;


# direct methods
.method private constructor <init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/sdk/AppScreen;->name:Lcom/honeyspace/sdk/HoneyScreen$Name;

    .line 4
    iput-object p2, p0, Lcom/honeyspace/sdk/AppScreen;->reapplyState:Lcom/honeyspace/sdk/HoneyState;

    const/high16 p1, 0x40000000    # 2.0f

    .line 5
    iput p1, p0, Lcom/honeyspace/sdk/AppScreen;->capturedBlurFactor:F

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    .line 6
    sget-object p1, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    .line 7
    sget-object p2, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    :cond_1
    const/4 p3, 0x0

    .line 8
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/AppScreen;-><init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;Lkotlin/jvm/internal/f;)V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/sdk/AppScreen;-><init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;)V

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

    invoke-interface {p1}, Lcom/honeyspace/sdk/BackgroundUtils;->getHomeUpBlurFactor()F

    move-result p0

    goto :goto_0

    :cond_0
    const/high16 p0, 0x40000000    # 2.0f

    :goto_0
    return p0
.end method

.method public getCapturedBlurFactor()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/AppScreen;->capturedBlurFactor:F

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
    .locals 1

    const-string p0, "res"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "backgroundUtils"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    const/4 v0, 0x1

    invoke-static {p2, p0, v0, p0}, Lcom/honeyspace/sdk/BackgroundUtils$DefaultImpls;->useDimForBlur$default(Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;ILjava/lang/Object;)Z

    move-result p0

    const/high16 v0, 0x42c80000    # 100.0f

    if-eqz p0, :cond_0

    sget p0, Lcom/honeyspace/sdk/R$integer;->config_PageEditBgDarken:I

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    :goto_0
    int-to-float p0, p0

    div-float/2addr p0, v0

    goto :goto_1

    :cond_0
    invoke-interface {p2}, Lcom/honeyspace/sdk/BackgroundUtils;->useHomeUpDimFactor()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-interface {p2}, Lcom/honeyspace/sdk/BackgroundUtils;->getHomeUpDimFactor()F

    move-result p0

    goto :goto_1

    :cond_1
    invoke-interface {p2}, Lcom/honeyspace/sdk/BackgroundUtils;->isCurveEffectNeeded()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    invoke-interface {p2}, Lcom/honeyspace/sdk/BackgroundUtils;->isDimOnly()Z

    move-result p0

    if-eqz p0, :cond_3

    sget p0, Lcom/honeyspace/sdk/R$integer;->config_appsBgDarkenDimOnly:I

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    goto :goto_0

    :cond_3
    sget p0, Lcom/honeyspace/sdk/R$integer;->config_appsBgDarken:I

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    goto :goto_0

    :goto_1
    return p0
.end method

.method public getMaxY(Landroid/content/res/Resources;Lcom/honeyspace/sdk/BackgroundUtils;)F
    .locals 2

    const-string v0, "res"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backgroundUtils"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p2, v0, v1, v0}, Lcom/honeyspace/sdk/BackgroundUtils$DefaultImpls;->useHomeUpBlurFactor$default(Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/honeyspace/sdk/R$integer;->wallpaper_view_blur_max_y:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0, p2}, Lcom/honeyspace/sdk/AppScreen;->getBlurFactor(Lcom/honeyspace/sdk/BackgroundUtils;)F

    move-result p0

    mul-float/2addr p0, p1

    goto :goto_0

    :cond_0
    sget v0, Lcom/honeyspace/sdk/R$integer;->wallpaper_view_blur_max_y:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, p2}, Lcom/honeyspace/sdk/AppScreen;->getBlurFactor(Lcom/honeyspace/sdk/BackgroundUtils;)F

    move-result p0

    mul-float/2addr p0, v0

    sget p2, Lcom/honeyspace/sdk/R$integer;->wallpaper_view_blur_normal_max_y:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr p0, p1

    :goto_0
    return p0
.end method

.method public final getName()Lcom/honeyspace/sdk/HoneyScreen$Name;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/AppScreen;->name:Lcom/honeyspace/sdk/HoneyScreen$Name;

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

.method public getReapplyState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/AppScreen;->reapplyState:Lcom/honeyspace/sdk/HoneyState;

    return-object p0
.end method

.method public getScreenName()Lcom/honeyspace/sdk/HoneyScreen$Name;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/AppScreen;->name:Lcom/honeyspace/sdk/HoneyScreen$Name;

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
