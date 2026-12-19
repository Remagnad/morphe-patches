.class public final Lcom/honeyspace/ui/common/model/FolderStyle;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;,
        Lcom/honeyspace/ui/common/model/FolderStyle$Companion;,
        Lcom/honeyspace/ui/common/model/FolderStyle$IconColorId;,
        Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/model/FolderStyle$Companion;

.field public static final DEFAULT_COLOR_COUNT:I = 0x5

.field private static final FOLDER_ICON_NIGHT_COLOR:J = 0xcc4e4e59L

.field private static final FOLDER_ICON_TYPE_COLOR:I = 0x0

.field private static final FOLDER_ICON_TYPE_IMAGE:I = 0x1

.field public static final INVALID_COLOR:I = 0x1ffffff

.field public static final INVALID_VALUE:I = -0x1


# instance fields
.field private final backgroundData:[Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;

.field private final context:Landroid/content/Context;

.field private folderShape:I

.field private final globalSettingsDataSource$delegate:Lmm/d;

.field private iconSize:I

.field private iconType:I

.field private final openThemeDataSource$delegate:Lmm/d;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/model/FolderStyle$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/model/FolderStyle$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/model/FolderStyle;->Companion:Lcom/honeyspace/ui/common/model/FolderStyle$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->context:Landroid/content/Context;

    const-string v0, "FolderStyle"

    iput-object v0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->tag:Ljava/lang/String;

    new-instance v0, Lcom/honeyspace/ui/common/model/FolderStyle$openThemeDataSource$2;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/model/FolderStyle$openThemeDataSource$2;-><init>(Lcom/honeyspace/ui/common/model/FolderStyle;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->openThemeDataSource$delegate:Lmm/d;

    new-instance v0, Lcom/honeyspace/ui/common/model/FolderStyle$globalSettingsDataSource$2;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/model/FolderStyle$globalSettingsDataSource$2;-><init>(Lcom/honeyspace/ui/common/model/FolderStyle;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->globalSettingsDataSource$delegate:Lmm/d;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->SHAPE_ROUND_RECT:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/source/entity/ThemeItem;->CLOSE_FOLDER_SHAPE:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadInteger(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->SHAPE_ROUND_RECT:Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    :cond_1
    :goto_0
    iput v0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->folderShape:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/source/entity/ThemeItem;->CLOSE_FOLDER_TYPE:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadInteger(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result v0

    :goto_1
    iput v0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->iconType:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/honeyspace/ui/common/R$dimen;->app_icon_size:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->iconSize:I

    const/4 p1, 0x5

    new-array p1, p1, [Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->backgroundData:[Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;

    iget p1, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->iconType:I

    iget v0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->folderShape:I

    const-string v1, "init iconType:"

    const-string v2, "  folderShape:"

    const-string v3, " "

    invoke-static {v1, p1, v2, v0, v3}, Landroid/support/v4/media/e;->n(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/model/FolderStyle;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->context:Landroid/content/Context;

    return-object p0
.end method

.method private final getBackgroundColor(II)I
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->isDefaultTheme()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object p2, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->context:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-static {}, Lcom/honeyspace/ui/common/model/FolderStyle$IconColorId;->values()[Lcom/honeyspace/ui/common/model/FolderStyle$IconColorId;

    move-result-object v0

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/FolderStyle$IconColorId;->getId()I

    move-result v0

    invoke-virtual {p2, v0, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p2

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    invoke-static {}, Lcom/honeyspace/sdk/source/entity/ThemeItem;->values()[Lcom/honeyspace/sdk/source/entity/ThemeItem;

    move-result-object v2

    aget-object p2, v2, p2

    invoke-interface {v0, p2}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadColor(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result p2

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->isDefaultTheme()Z

    move-result v0

    if-nez v0, :cond_1

    const v0, 0x1ffffff

    if-ne p2, v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {}, Lcom/honeyspace/ui/common/model/FolderStyle$IconColorId;->values()[Lcom/honeyspace/ui/common/model/FolderStyle$IconColorId;

    move-result-object p2

    aget-object p1, p2, p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/model/FolderStyle$IconColorId;->getId()I

    move-result p1

    invoke-virtual {p0, p1, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p2

    :cond_1
    return p2
.end method

.method public static synthetic getColoredBg$default(Lcom/honeyspace/ui/common/model/FolderStyle;Landroid/content/Context;IILjava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColor(I)I

    move-result p2

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColoredBg(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private final getColoredBitmap(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    .locals 2

    sget-object v0, Lcom/honeyspace/ui/common/util/BitmapUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/BitmapUtils;

    invoke-static {}, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->values()[Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;

    move-result-object v1

    iget p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->folderShape:I

    aget-object p0, v1, p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/FolderStyle$IconShapeId;->getId()I

    move-result p0

    invoke-virtual {v0, p1, p0, p2}, Lcom/honeyspace/ui/common/util/BitmapUtils;->createColoredBitmap(Landroid/content/res/Resources;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private final getGlobalSettingsDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->globalSettingsDataSource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-object p0
.end method

.method private final getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->openThemeDataSource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    return-object p0
.end method

.method private final isWallpaperTheme()Z
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getGlobalSettingsDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getWALLPAPER_THEME_STATE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method


# virtual methods
.method public final getColor(I)I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->isDefaultTheme()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->isNightModeTheme()Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    const p0, -0x33b1b1a7    # -5.4081892E7f

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->backgroundData:[Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;

    aget-object v0, v0, p1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->getColor()I

    move-result p0

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/honeyspace/sdk/source/entity/ThemeItem;->CLOSE_FOLDER_COLOR_1:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    add-int/2addr v0, p1

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getBackgroundColor(II)I

    move-result p0

    :goto_0
    return p0
.end method

.method public final getColorIndex(I)I
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->isDefaultTheme()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->isNightModeTheme()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x33b1b1a7    # -5.4081892E7f

    if-ne p1, v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->backgroundData:[Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;

    array-length v0, p0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->getColor()I

    move-result v3

    if-ne v3, p1, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    if-eqz v3, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v1, -0x1

    :goto_2
    return v1
.end method

.method public final getColoredBg(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->iconType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/source/entity/ThemeItem;->HOMESCREEN_IC_FOLDER_DEFAULT:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object p1, Lcom/honeyspace/ui/common/util/BitmapUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/BitmapUtils;

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/util/BitmapUtils;->drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    iget p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->iconSize:I

    invoke-static {p1, p0, p0, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    const-string p1, "createScaledBitmap(\n    \u2026   true\n                )"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :cond_0
    :try_start_0
    const-string v0, "createColoredBitmap"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColorIndex(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, -0x1

    const-string v2, "context.resources"

    if-ne v0, v1, :cond_1

    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColoredBitmap(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p0

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->backgroundData:[Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;

    aget-object v0, v1, v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    move-object p0, v0

    goto :goto_1

    :cond_3
    :goto_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColoredBitmap(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

.method public final getHasIconTitleBg()Z
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/source/entity/ThemeItem;->TITLE_BACKGROUND:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final getIconSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->iconSize:I

    return p0
.end method

.method public final getSupportColorButton()Z
    .locals 1

    iget p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->iconType:I

    if-eqz p0, :cond_1

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final initBackgroundData(Landroid/content/res/Resources;)V
    .locals 7

    const-string v0, "resources"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/source/entity/ThemeItem;->CLOSE_FOLDER_COLOR_1:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    sget-object v1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$dimen;->app_icon_size_tablet:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$dimen;->app_icon_size:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    :goto_0
    iput v1, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->iconSize:I

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->backgroundData:[Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;

    invoke-static {v1}, Lnm/j;->h1([Ljava/lang/Object;)Lan/c;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v2, v1

    check-cast v2, Lnm/t;

    invoke-virtual {v2}, Lnm/t;->a()I

    move-result v2

    add-int/lit8 v3, v0, 0x1

    invoke-direct {p0, v2, v0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getBackgroundColor(II)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColoredBitmap(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v4

    iget-object v5, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->backgroundData:[Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;

    new-instance v6, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;

    invoke-direct {v6, v0, v4}, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;-><init>(ILandroid/graphics/Bitmap;)V

    aput-object v6, v5, v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->isDefaultTheme()Z

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "themeColor: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move v0, v3

    goto :goto_1

    :cond_1
    return-void
.end method

.method public final isDefaultTheme()Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result p0

    return p0
.end method

.method public final isNightModeTheme()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v0, 0x20

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final setIconSize(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->iconSize:I

    return-void
.end method

.method public final supportThemeColor()Z
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->isDefaultTheme()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/honeyspace/ui/common/model/FolderStyle;->iconType:I

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->isDefaultTheme()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->isWallpaperTheme()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
