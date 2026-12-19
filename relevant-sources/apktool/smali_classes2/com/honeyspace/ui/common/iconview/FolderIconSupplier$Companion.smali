.class public final Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;-><init>()V

    return-void
.end method

.method public static synthetic createBackgroundBitmap$default(Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;Landroid/content/Context;ILandroid/graphics/Bitmap;ZIZILjava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 7

    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p5

    sget p8, Lcom/honeyspace/ui/common/R$color;->folder_icon_default_background_color:I

    const/4 v0, 0x0

    invoke-virtual {p5, p8, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p5

    :cond_0
    move v5, p5

    and-int/lit8 p5, p7, 0x20

    if-eqz p5, :cond_1

    const/4 p6, 0x0

    :cond_1
    move v6, p6

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->createBackgroundBitmap(Landroid/content/Context;ILandroid/graphics/Bitmap;ZIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private final drawShadow(Landroid/content/Context;IILandroid/graphics/Canvas;)V
    .locals 6

    :try_start_0
    const-string v0, "decodeResource shadow"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getShadow(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v1, "getShadow(context).copy(\u2026p.Config.ARGB_8888, true)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    invoke-static {}, Landroid/os/Trace;->endSection()V

    :try_start_1
    const-string v1, "decodeResource mask"

    invoke-static {v1}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getBgMask(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {p0, p1, v1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance v3, Landroid/graphics/PorterDuffXfermode;

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v4}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    const/4 v3, 0x0

    invoke-virtual {p1, p0, v3, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, p2, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    const/4 p2, 0x0

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    invoke-virtual {p1, p0, v3, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    int-to-float p1, p3

    int-to-float p0, p0

    div-float/2addr p1, p0

    sget-object p0, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p4, v2, p0}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p4}, Landroid/graphics/Canvas;->save()I

    move-result p0

    invoke-virtual {p4, p1, p1}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->access$getPAINTER$cp()Landroid/graphics/Paint;

    move-result-object p1

    invoke-virtual {p4, v0, v3, v3, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual {p4, p0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0

    :catchall_1
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

.method private final getBgMask(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 2

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->access$getBG_MASK$cp()Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getDensity()I

    move-result v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    if-ne v0, v1, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/honeyspace/ui/common/R$drawable;->ic_bg_container_onedot_mask:I

    invoke-static {p0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->access$setBG_MASK$cp(Landroid/graphics/Bitmap;)V

    const-string p1, "decodeResource(\n        \u2026G_MASK = it\n            }"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static synthetic getChildPosition$default(Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;IIZZILjava/lang/Object;)Landroid/graphics/Point;
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getChildPosition(IIZZ)Landroid/graphics/Point;

    move-result-object p0

    return-object p0
.end method

.method private final getGapRatio()F
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getIconGrid()I

    move-result p0

    int-to-float p0, p0

    const v0, 0x3d23d70a    # 0.04f

    div-float/2addr v0, p0

    const/4 p0, 0x3

    int-to-float p0, p0

    mul-float/2addr v0, p0

    return v0
.end method

.method private final getShadow(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 2

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->access$getBG_SHADOW$cp()Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getDensity()I

    move-result v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    if-ne v0, v1, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/honeyspace/ui/common/R$drawable;->ic_bg_container_onedot:I

    invoke-static {p0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->access$setBG_SHADOW$cp(Landroid/graphics/Bitmap;)V

    const-string p1, "decodeResource(\n        \u2026SHADOW = it\n            }"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public final createBackgroundBitmap(Landroid/content/Context;ILandroid/graphics/Bitmap;ZIZ)Landroid/graphics/Bitmap;
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "source"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p6, :cond_0

    int-to-float p2, p2

    const/high16 p6, 0x3fc00000    # 1.5f

    mul-float/2addr p2, p6

    float-to-int p2, p2

    :cond_0
    sget-object p6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p2, p6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p6

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->densityDpi:I

    invoke-virtual {p6, v0}, Landroid/graphics/Bitmap;->setDensity(I)V

    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    if-eqz p4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    invoke-static {p3, p2, p2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-virtual {p6}, Landroid/graphics/Bitmap;->getDensity()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/graphics/Bitmap;->setDensity(I)V

    :goto_0
    invoke-static {}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->access$getPAINTER$cp()Landroid/graphics/Paint;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, p3, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    if-eqz p4, :cond_2

    invoke-static {p5}, Landroid/graphics/Color;->alpha(I)I

    move-result p3

    if-eqz p3, :cond_2

    invoke-direct {p0, p1, p5, p2, v0}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->drawShadow(Landroid/content/Context;IILandroid/graphics/Canvas;)V

    :cond_2
    return-object p6
.end method

.method public final getChildPosition(IIZZ)Landroid/graphics/Point;
    .locals 4

    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0}, Landroid/graphics/Point;-><init>()V

    if-eqz p4, :cond_0

    int-to-float p1, p1

    const/high16 p4, 0x3fc00000    # 1.5f

    mul-float/2addr p1, p4

    float-to-int p1, p1

    :cond_0
    sget-object p4, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    invoke-virtual {p4}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getIconGrid()I

    move-result v0

    int-to-float v1, p1

    invoke-direct {p4}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getGapRatio()F

    move-result v2

    mul-float/2addr v2, v1

    invoke-virtual {p4}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getSizeRatio()F

    move-result p4

    mul-float/2addr p4, v1

    add-int/lit8 v3, v0, -0x1

    int-to-float v3, v3

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    int-to-float v3, v0

    mul-float/2addr v3, p4

    sub-float/2addr v1, v3

    const/4 v3, 0x2

    int-to-float v3, v3

    div-float/2addr v1, v3

    add-float/2addr v2, p4

    rem-int v3, p2, v0

    int-to-float v3, v3

    mul-float/2addr v3, v2

    add-float/2addr v3, v1

    float-to-int v3, v3

    iput v3, p0, Landroid/graphics/Point;->x:I

    div-int/2addr p2, v0

    int-to-float p2, p2

    mul-float/2addr v2, p2

    add-float/2addr v2, v1

    float-to-int p2, v2

    iput p2, p0, Landroid/graphics/Point;->y:I

    if-eqz p3, :cond_1

    float-to-int p2, p4

    sub-int/2addr p1, p2

    sub-int/2addr p1, v3

    iput p1, p0, Landroid/graphics/Point;->x:I

    :cond_1
    return-object p0
.end method

.method public final getIconGrid()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->access$getIconGrid$cp()I

    move-result p0

    return p0
.end method

.method public final getMaxCountInPreview()I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getIconGrid()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getIconGrid()I

    move-result p0

    mul-int/2addr p0, v0

    return p0
.end method

.method public final getSizeRatio()F
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getIconGrid()I

    move-result p0

    int-to-float p0, p0

    const v0, 0x3e570a3d    # 0.21f

    div-float/2addr v0, p0

    const/4 p0, 0x3

    int-to-float p0, p0

    mul-float/2addr v0, p0

    return v0
.end method

.method public final setIconGrid(I)V
    .locals 0

    invoke-static {p1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->access$setIconGrid$cp(I)V

    return-void
.end method
