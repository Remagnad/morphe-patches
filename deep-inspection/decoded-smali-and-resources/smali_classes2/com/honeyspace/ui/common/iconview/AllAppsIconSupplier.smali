.class public final Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/iconview/IconSupplier;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final context:Landroid/content/Context;

.field private defaultThemeAllAppsIcon:Landroid/graphics/drawable/Drawable;

.field private icon:Landroid/graphics/drawable/Drawable;

.field private openThemeAllAppsIcon:Landroid/graphics/drawable/Drawable;

.field private final openThemeDataSource$delegate:Lmm/d;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->context:Landroid/content/Context;

    const-string p1, "AllAppsIconSupplier"

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->tag:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier$openThemeDataSource$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier$openThemeDataSource$2;-><init>(Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->openThemeDataSource$delegate:Lmm/d;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->getDefaultIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->defaultThemeAllAppsIcon:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->getThemeIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->openThemeAllAppsIcon:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->createIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->icon:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->context:Landroid/content/Context;

    return-object p0
.end method

.method private final createIcon()Landroid/graphics/drawable/Drawable;
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultIconTheme()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->defaultThemeAllAppsIcon:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->openThemeAllAppsIcon:Landroid/graphics/drawable/Drawable;

    :goto_0
    return-object p0
.end method

.method private final getDefaultIcon()Landroid/graphics/drawable/Drawable;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lcom/honeyspace/ui/common/R$drawable;->adaptive_ic_allapps:I

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const/16 v1, 0x30

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->semGetDrawableForIconTray(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const-string v0, "context.packageManager.s\u2026CON_MASK_COLORTHEME\n    )"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->openThemeDataSource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    return-object p0
.end method

.method private final getThemeIcon()Landroid/graphics/drawable/Drawable;
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultIconTheme()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->defaultThemeAllAppsIcon:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/source/entity/ThemeItem;->IC_ALLAPPS:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->getDefaultIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_1
    move-object p0, v0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public clear()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/iconview/IconSupplier$DefaultImpls;->clear(Lcom/honeyspace/ui/common/iconview/IconSupplier;)V

    return-void
.end method

.method public get()Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->icon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->get()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public updateIcon()V
    .locals 1

    .line 2
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->getDefaultIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->defaultThemeAllAppsIcon:Landroid/graphics/drawable/Drawable;

    .line 3
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->getThemeIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->openThemeAllAppsIcon:Landroid/graphics/drawable/Drawable;

    .line 4
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->createIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;->icon:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public updateIcon(Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/iconview/IconSupplier$DefaultImpls;->updateIcon(Lcom/honeyspace/ui/common/iconview/IconSupplier;Lcom/honeyspace/sdk/source/entity/IconItem;)V

    return-void
.end method

.method public updateIconSize(I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/iconview/IconSupplier$DefaultImpls;->updateIconSize(Lcom/honeyspace/ui/common/iconview/IconSupplier;I)V

    return-void
.end method
