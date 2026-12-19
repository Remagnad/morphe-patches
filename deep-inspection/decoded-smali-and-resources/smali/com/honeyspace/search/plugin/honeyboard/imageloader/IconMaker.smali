.class public final Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final SEM_ICON_MASK_COLORTHEME:I

.field private final SEM_ICON_MASK_SQUIRCLE:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    iput v0, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->SEM_ICON_MASK_SQUIRCLE:I

    const/16 v0, 0x20

    iput v0, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->SEM_ICON_MASK_COLORTHEME:I

    return-void
.end method

.method public static final synthetic access$getDrawableFromBitmap(Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Drawable;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->getDrawableFromBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getDrawableFromUri(Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->getDrawableFromUri(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private final getActivityIconAndLabelFromPackageManager(Landroid/content/pm/PackageManager;Lc9/w0;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;
    .locals 3

    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p2}, Lc9/w0;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lc9/w0;->a()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget v1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->SEM_ICON_MASK_SQUIRCLE:I

    iget v2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->SEM_ICON_MASK_COLORTHEME:I

    or-int/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/content/pm/PackageManager;->semGetActivityIconForIconTray(Landroid/content/ComponentName;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p0

    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p2}, Lc9/w0;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lc9/w0;->a()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, v1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-virtual {p1, v0, p2}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p1

    const-string p2, "it"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    invoke-direct {p2, p0, p1}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;-><init>(Landroid/graphics/Bitmap;Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method private final getApplicationIconAndLabelFromPackageManager(Landroid/content/pm/PackageManager;Lc9/w0;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;
    .locals 3

    invoke-virtual {p2}, Lc9/w0;->d()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->SEM_ICON_MASK_SQUIRCLE:I

    iget v2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->SEM_ICON_MASK_COLORTHEME:I

    or-int/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/content/pm/PackageManager;->semGetApplicationIconForIconTray(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {p2}, Lc9/w0;->d()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p1

    const-string p2, "it"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    invoke-direct {p2, p0, p1}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;-><init>(Landroid/graphics/Bitmap;Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public static synthetic getDrawable$default(Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;ILjava/lang/Object;)Lkotlinx/coroutines/flow/Flow;
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->getDrawable(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    return-object p0
.end method

.method private final getDrawableFromBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Drawable;
    .locals 0

    if-eqz p2, :cond_0

    new-instance p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private final getDrawableFromUri(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 0

    const/4 p0, 0x4

    if-ne p3, p0, :cond_0

    new-instance p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/CircleLoaderIcon;

    new-instance p3, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;

    invoke-direct {p3, p2, p4}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;-><init>(Landroid/net/Uri;Ljava/lang/String;)V

    invoke-direct {p0, p3}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/CircleLoaderIcon;-><init>(Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/CircleLoaderIcon;->getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-instance p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;

    invoke-direct {p0, p2, p4}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;-><init>(Landroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;->getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public final getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .locals 5

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v1, "createBitmap(\n          \u2026g.ARGB_8888\n            )"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v4, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    const-string v0, "getBitmapFromDrawable"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public final getDrawable(Landroid/content/Context;Landroid/graphics/Bitmap;)Lkotlinx/coroutines/flow/Flow;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/graphics/Bitmap;",
            ")",
            "Lkotlinx/coroutines/flow/Flow<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;-><init>(Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;Landroid/content/Context;Landroid/graphics/Bitmap;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    return-object p0
.end method

.method public final getDrawable(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Lkotlinx/coroutines/flow/Flow;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "I",
            "Ljava/lang/String;",
            ")",
            "Lkotlinx/coroutines/flow/Flow<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;

    const/4 v7, 0x0

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;-><init>(Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    return-object p0
.end method
