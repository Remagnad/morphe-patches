.class public final Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$Companion;,
        Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$PageIndicatorBorderUpdater;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$Companion;

.field private static final MARKER_DEFAULT_THEME_ALPHA:F = 0.71428573f

.field private static final MARKER_FADE_DURATION_MS:J = 0x1f4L

.field private static final MARKER_OPEN_THEME_ALPHA:F = 0.5f

.field private static final SINE_IN_OUT_90:Landroid/view/animation/PathInterpolator;


# instance fields
.field private activeDrawable:Landroid/graphics/drawable/Drawable;

.field private currentType:I

.field private icon:Landroid/widget/ImageView;

.field private inactiveDrawable:Landroid/graphics/drawable/Drawable;

.field private index:I

.field private isActive:Z

.field private final openThemeDataSource$delegate:Lmm/d;

.field private pageIndicatorBorderUpdater:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$PageIndicatorBorderUpdater;

.field private size:I

.field private final tag:Ljava/lang/String;

.field private transitionDrawable:Landroid/graphics/drawable/TransitionDrawable;

.field private final whiteBgColorUpdater$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->Companion:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$Companion;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3dcccccd    # 0.1f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3ea8f5c3    # 0.33f

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->SINE_IN_OUT_90:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    .line 1
    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    .line 2
    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p2, "PageIndicatorMarker"

    .line 5
    iput-object p2, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->tag:Ljava/lang/String;

    .line 6
    new-instance p2, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$openThemeDataSource$2;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$openThemeDataSource$2;-><init>(Landroid/content/Context;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->openThemeDataSource$delegate:Lmm/d;

    .line 7
    new-instance p2, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$whiteBgColorUpdater$2;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$whiteBgColorUpdater$2;-><init>(Landroid/content/Context;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->whiteBgColorUpdater$delegate:Lmm/d;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    .line 3
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private final changeColorForDimModeWhiteBG()V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->changeImageViewColorFilter(Landroid/widget/ImageView;Z)V

    goto :goto_0

    :cond_0
    const-string p0, "icon"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method private final changeColorForOverlayApps()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->isDarkMode(Landroid/content/Context;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->changeImageViewColorFilter(Landroid/widget/ImageView;Z)V

    return-void

    :cond_0
    const-string p0, "icon"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final changeColorForStackedWidgetBG()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->isDarkMode(Landroid/content/Context;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->changeImageViewColorFilter(Landroid/widget/ImageView;Z)V

    return-void

    :cond_0
    const-string p0, "icon"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final changeColorForWhiteBG()V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->getWhiteBgColorUpdater()Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;->getDarkFont()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->changeImageViewColorFilter(Landroid/widget/ImageView;Z)V

    goto :goto_0

    :cond_0
    const-string p0, "icon"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method private final changeImageViewColorFilter(Landroid/widget/ImageView;Z)V
    .locals 0

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    sget p2, Lcom/honeyspace/ui/common/R$color;->image_filter_dark_color:I

    invoke-virtual {p0, p2}, Landroid/content/Context;->getColor(I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setColorFilter(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    sget p2, Lcom/honeyspace/ui/common/R$color;->image_filter_white_color:I

    invoke-virtual {p0, p2}, Landroid/content/Context;->getColor(I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setColorFilter(I)V

    :goto_0
    return-void
.end method

.method private final getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->openThemeDataSource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    return-object p0
.end method

.method private final getWhiteBgColorUpdater()Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->whiteBgColorUpdater$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    return-object p0
.end method

.method private final hasThemeDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Z
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Theme drawable for page indicator is not exist. Type : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private final isDarkMode(Landroid/content/Context;)Z
    .locals 0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 p1, 0x20

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final setMarkerDrawables()V
    .locals 6

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setMarkerDrawables isDefaultTheme = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->currentType:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_9

    if-eq v1, v3, :cond_6

    if-eq v1, v2, :cond_3

    const/4 v4, 0x3

    if-eq v1, v4, :cond_0

    const-string v0, "Invalid drawable type!!"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_0
    if-nez v0, :cond_2

    sget-object v0, Lcom/honeyspace/sdk/source/entity/ThemeItem;->HOMESCREEN_MENU_PAGE_NAVI_HEADLINES:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->hasThemeDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->setThemeDrawables(Lcom/honeyspace/sdk/source/entity/ThemeItem;)V

    goto/16 :goto_4

    :cond_2
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$drawable;->homescreen_menu_page_navi_headlines_f:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "resources.getDrawable(R.\u2026nu_page_navi_headlines_f)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->activeDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$drawable;->homescreen_menu_page_navi_headlines:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "resources.getDrawable(R.\u2026menu_page_navi_headlines)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->inactiveDrawable:Landroid/graphics/drawable/Drawable;

    goto/16 :goto_4

    :cond_3
    if-nez v0, :cond_5

    sget-object v0, Lcom/honeyspace/sdk/source/entity/ThemeItem;->HOMESCREEN_MENU_PAGE_NAVI_PLUS:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->hasThemeDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->setThemeDrawables(Lcom/honeyspace/sdk/source/entity/ThemeItem;)V

    goto/16 :goto_4

    :cond_5
    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$drawable;->homescreen_menu_page_navi_plus_f:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "resources.getDrawable(R.\u2026en_menu_page_navi_plus_f)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->activeDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$drawable;->homescreen_menu_page_navi_plus:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "resources.getDrawable(R.\u2026reen_menu_page_navi_plus)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->inactiveDrawable:Landroid/graphics/drawable/Drawable;

    goto :goto_4

    :cond_6
    if-nez v0, :cond_8

    sget-object v0, Lcom/honeyspace/sdk/source/entity/ThemeItem;->HOMESCREEN_MENU_PAGE_NAVI_HOME:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->hasThemeDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Z

    move-result v1

    if-nez v1, :cond_7

    goto :goto_2

    :cond_7
    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->setThemeDrawables(Lcom/honeyspace/sdk/source/entity/ThemeItem;)V

    goto :goto_4

    :cond_8
    :goto_2
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$drawable;->homescreen_menu_page_navi_home_f:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "resources.getDrawable(R.\u2026en_menu_page_navi_home_f)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->activeDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$drawable;->homescreen_menu_page_navi_home:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "resources.getDrawable(R.\u2026reen_menu_page_navi_home)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->inactiveDrawable:Landroid/graphics/drawable/Drawable;

    goto :goto_4

    :cond_9
    if-nez v0, :cond_b

    sget-object v0, Lcom/honeyspace/sdk/source/entity/ThemeItem;->HOMESCREEN_MENU_PAGE_NAVI_DEFAULT:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->hasThemeDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_3

    :cond_a
    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->setThemeDrawables(Lcom/honeyspace/sdk/source/entity/ThemeItem;)V

    goto :goto_4

    :cond_b
    :goto_3
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$drawable;->homescreen_menu_page_navi_default_f:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "resources.getDrawable(R.\u2026menu_page_navi_default_f)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->activeDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$drawable;->homescreen_menu_page_navi_default:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "resources.getDrawable(R.\u2026n_menu_page_navi_default)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->inactiveDrawable:Landroid/graphics/drawable/Drawable;

    :goto_4
    new-instance v0, Landroid/graphics/drawable/TransitionDrawable;

    new-array v1, v2, [Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->inactiveDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v4, 0x0

    if-eqz v2, :cond_e

    const/4 v5, 0x0

    aput-object v2, v1, v5

    iget-object v2, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->activeDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_d

    aput-object v2, v1, v3

    invoke-direct {v0, v1}, Landroid/graphics/drawable/TransitionDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->transitionDrawable:Landroid/graphics/drawable/TransitionDrawable;

    iget-object v1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz v1, :cond_c

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->setContentDescription()V

    return-void

    :cond_c
    const-string p0, "icon"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_d
    const-string p0, "activeDrawable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_e
    const-string p0, "inactiveDrawable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method

.method private final setThemeDrawables(Lcom/honeyspace/sdk/source/entity/ThemeItem;)V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->activeDrawable:Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->inactiveDrawable:Landroid/graphics/drawable/Drawable;

    :cond_0
    return-void
.end method


# virtual methods
.method public final activate(Z)V
    .locals 6

    new-instance v0, Landroid/graphics/drawable/TransitionDrawable;

    const/4 v1, 0x2

    new-array v1, v1, [Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->inactiveDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x0

    if-eqz v2, :cond_a

    const/4 v4, 0x0

    aput-object v2, v1, v4

    iget-object v2, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->activeDrawable:Landroid/graphics/drawable/Drawable;

    const-string v4, "activeDrawable"

    if-eqz v2, :cond_9

    const/4 v5, 0x1

    aput-object v2, v1, v5

    invoke-direct {v0, v1}, Landroid/graphics/drawable/TransitionDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->transitionDrawable:Landroid/graphics/drawable/TransitionDrawable;

    iget-object v1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    const-string v2, "icon"

    if-eqz v1, :cond_8

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->isActive:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_4

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_0

    sget-object v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->SINE_IN_OUT_90:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x1f4

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->transitionDrawable:Landroid/graphics/drawable/TransitionDrawable;

    const-string v0, "transitionDrawable"

    if-eqz p1, :cond_2

    invoke-virtual {p1, v5}, Landroid/graphics/drawable/TransitionDrawable;->setCrossFadeEnabled(Z)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->transitionDrawable:Landroid/graphics/drawable/TransitionDrawable;

    if-eqz p1, :cond_1

    const/16 v0, 0x1f4

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/TransitionDrawable;->startTransition(I)V

    goto :goto_0

    :cond_1
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_2
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_4
    iget-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->activeDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_6

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz p1, :cond_5

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    :goto_0
    iput-boolean v5, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->isActive:Z

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->setContentDescription()V

    return-void

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_6
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_7
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_8
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_9
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_a
    const-string p0, "inactiveDrawable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public final changeColor(Z)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    xor-int/lit8 p1, p1, 0x1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->changeImageViewColorFilter(Landroid/widget/ImageView;Z)V

    return-void

    :cond_0
    const-string p0, "icon"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final changeColorForBg(I)V
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->getWhiteBgColorUpdater()Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;->getDarkFont()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "changeColorForBg state : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", darkFont : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x6

    if-eq p1, v1, :cond_1

    packed-switch p1, :pswitch_data_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->changeColorForWhiteBG()V

    goto :goto_0

    :pswitch_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->isDarkMode(Landroid/content/Context;)Z

    move-result v1

    xor-int/2addr v0, v1

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->changeImageViewColorFilter(Landroid/widget/ImageView;Z)V

    goto :goto_0

    :cond_0
    const-string p0, "icon"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :pswitch_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->changeColorForOverlayApps()V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->changeColorForStackedWidgetBG()V

    goto :goto_0

    :cond_2
    :pswitch_2
    invoke-direct {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->changeColorForDimModeWhiteBG()V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getType()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->currentType:I

    return p0
.end method

.method public final inactivate(Z)V
    .locals 8

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x3f36db6e

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f000000    # 0.5f

    :goto_0
    new-instance v1, Landroid/graphics/drawable/TransitionDrawable;

    const/4 v2, 0x2

    new-array v2, v2, [Landroid/graphics/drawable/Drawable;

    iget-object v3, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->activeDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v4, 0x0

    if-eqz v3, :cond_b

    const/4 v5, 0x0

    aput-object v3, v2, v5

    iget-object v3, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->inactiveDrawable:Landroid/graphics/drawable/Drawable;

    const-string v6, "inactiveDrawable"

    if-eqz v3, :cond_a

    const/4 v7, 0x1

    aput-object v3, v2, v7

    invoke-direct {v1, v2}, Landroid/graphics/drawable/TransitionDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->transitionDrawable:Landroid/graphics/drawable/TransitionDrawable;

    iget-object v2, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    const-string v3, "icon"

    if-eqz v2, :cond_9

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->isActive:Z

    if-eqz v1, :cond_5

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_1

    sget-object v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->SINE_IN_OUT_90:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_1

    const-wide/16 v0, 0x1f4

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_1
    iget-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->transitionDrawable:Landroid/graphics/drawable/TransitionDrawable;

    const-string v0, "transitionDrawable"

    if-eqz p1, :cond_3

    invoke-virtual {p1, v7}, Landroid/graphics/drawable/TransitionDrawable;->setCrossFadeEnabled(Z)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->transitionDrawable:Landroid/graphics/drawable/TransitionDrawable;

    if-eqz p1, :cond_2

    const/16 v0, 0x1f4

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/TransitionDrawable;->startTransition(I)V

    goto :goto_1

    :cond_2
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_3
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_4
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_5
    iget-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz p1, :cond_8

    iget-object v1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->inactiveDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_7

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz p1, :cond_6

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    :goto_1
    iput-boolean v5, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->isActive:Z

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->setContentDescription()V

    return-void

    :cond_6
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_7
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_8
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_9
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_a
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_b
    const-string p0, "activeDrawable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method

.method public onFinishInflate()V
    .locals 2

    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    const-string v0, "onFinishInflate set marker"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget v0, Lcom/honeyspace/ui/common/R$id;->icon:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.icon)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$drawable;->homescreen_menu_page_navi_default_f:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "resources.getDrawable(R.\u2026menu_page_navi_default_f)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->activeDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$drawable;->homescreen_menu_page_navi_default:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "resources.getDrawable(R.\u2026n_menu_page_navi_default)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->inactiveDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->inactivate(Z)V

    return-void
.end method

.method public onLayout(ZIIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->isActive:Z

    if-eqz p1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->pageIndicatorBorderUpdater:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$PageIndicatorBorderUpdater;

    if-eqz p0, :cond_1

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$PageIndicatorBorderUpdater;->refreshPageIndicatorBorder()V

    goto :goto_0

    :cond_0
    const-string p0, "pageIndicatorBorderUpdater"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public final setContentDescription()V
    .locals 5

    iget v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->currentType:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v2, 0x3

    if-eq v0, v2, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/honeyspace/ui/common/R$string;->default_scroll_format:I

    new-array v1, v1, [Ljava/lang/Object;

    iget v3, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->index:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    iget v3, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->size:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v1, v4

    invoke-virtual {v0, v2, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->isActive:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$string;->selected:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$string;->not_selected:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    :cond_2
    const-string v2, " "

    invoke-static {v0, v2, v1}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->currentType:I

    if-ne v1, v4, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$string;->default_page:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ", "

    invoke-static {v0, v2, v1}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    sget-object v0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->Companion:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;->getMinusOneAppTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$string;->add_page:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "resources.getString(R.string.add_page)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_5
    :goto_1
    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final setMarkerSize(I)V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->icon:Landroid/widget/ImageView;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/FrameLayout$LayoutParams;

    iget v0, p0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    :cond_0
    return-void

    :cond_1
    const-string p0, "icon"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final setRefreshPageIndicatorBorderCallback(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$PageIndicatorBorderUpdater;)V
    .locals 1

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->pageIndicatorBorderUpdater:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker$PageIndicatorBorderUpdater;

    return-void
.end method

.method public final setType(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->currentType:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->setMarkerDrawables()V

    return-void
.end method

.method public final updateContentDescription(II)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->index:I

    iput p2, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->size:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorMarker;->setContentDescription()V

    return-void
.end method
