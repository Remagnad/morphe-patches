.class public final Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/iconview/IconSupplier;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$Companion;
    }
.end annotation


# static fields
.field public static final BADGE_ICON_SCALE:F = 0.4f

.field public static final Companion:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$Companion;


# instance fields
.field private final context:Landroid/content/Context;

.field private defaultIcon:Landroid/graphics/drawable/Drawable;

.field private final honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

.field private icon:Landroid/graphics/drawable/Drawable;

.field private iconSize:I

.field private liveIconKey:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

.field private liveIconLastUpdatedTime:Ljava/lang/String;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field private final shortcutKey:Lcom/honeyspace/sdk/source/entity/ShortcutKey;

.field private final systemDefaultIcon$delegate:Lmm/d;

.field private final tag:Ljava/lang/String;

.field private final view:Landroid/view/View;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ShortcutKey;ILcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineScope;Landroid/graphics/drawable/Drawable;Landroid/view/View;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shortcutKey"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shortcutDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->context:Landroid/content/Context;

    .line 3
    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->shortcutKey:Lcom/honeyspace/sdk/source/entity/ShortcutKey;

    .line 4
    iput p3, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->iconSize:I

    .line 5
    iput-object p4, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    .line 6
    iput-object p5, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    .line 7
    iput-object p6, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 8
    iput-object p7, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->defaultIcon:Landroid/graphics/drawable/Drawable;

    .line 9
    iput-object p8, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->view:Landroid/view/View;

    const-string p1, "DeepShortcutIconSupplier"

    .line 10
    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->tag:Ljava/lang/String;

    .line 11
    new-instance p1, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$systemDefaultIcon$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$systemDefaultIcon$2;-><init>(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->systemDefaultIcon$delegate:Lmm/d;

    const-string p1, ""

    .line 12
    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->liveIconLastUpdatedTime:Ljava/lang/String;

    .line 13
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object p1

    const/4 p2, 0x0

    .line 14
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->getBaseIcon(Landroid/content/pm/ShortcutInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-direct {p0, p2, p1, p3}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->createIcon(ZLandroid/content/pm/ShortcutInfo;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->icon:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ShortcutKey;ILcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineScope;Landroid/graphics/drawable/Drawable;Landroid/view/View;ILkotlin/jvm/internal/f;)V
    .locals 12

    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x40

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v10, v2

    goto :goto_0

    :cond_0
    move-object/from16 v10, p7

    :goto_0
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_1

    move-object v11, v2

    goto :goto_1

    :cond_1
    move-object/from16 v11, p8

    :goto_1
    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    .line 15
    invoke-direct/range {v3 .. v11}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ShortcutKey;ILcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineScope;Landroid/graphics/drawable/Drawable;Landroid/view/View;)V

    return-void
.end method

.method public static final synthetic access$createIcon(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;ZLandroid/content/pm/ShortcutInfo;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->createIcon(ZLandroid/content/pm/ShortcutInfo;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getBaseIcon(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;Landroid/content/pm/ShortcutInfo;)Landroid/graphics/drawable/Drawable;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->getBaseIcon(Landroid/content/pm/ShortcutInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getHoneySystemSource$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Lcom/honeyspace/sdk/HoneySystemSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    return-object p0
.end method

.method public static final synthetic access$getIcon$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->icon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public static final synthetic access$getIconSize$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->iconSize:I

    return p0
.end method

.method public static final synthetic access$getLiveIconKey$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->liveIconKey:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    return-object p0
.end method

.method public static final synthetic access$getShortcutInfo(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/content/pm/ShortcutInfo;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getSystemDefaultIcon(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/graphics/drawable/BitmapDrawable;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->getSystemDefaultIcon()Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getView$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->view:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$setIcon$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->icon:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public static final synthetic access$setLiveIconKey$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->liveIconKey:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    return-void
.end method

.method public static final synthetic access$setLiveIconLastUpdatedTime$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->liveIconLastUpdatedTime:Ljava/lang/String;

    return-void
.end method

.method private final createIcon(ZLandroid/content/pm/ShortcutInfo;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 2

    iget v0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->iconSize:I

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-direct {p0, v1, p3, p1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->drawBaseIcon(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Z)V

    invoke-direct {p0, v1, p2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->drawSmallIcon(Landroid/graphics/Canvas;Landroid/content/pm/ShortcutInfo;)V

    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {p1, p0, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object p1
.end method

.method public static synthetic createIcon$default(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;ZLandroid/content/pm/ShortcutInfo;Landroid/graphics/drawable/Drawable;ILjava/lang/Object;)Landroid/graphics/drawable/Drawable;
    .locals 0

    and-int/lit8 p4, p4, 0x1

    if-eqz p4, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->createIcon(ZLandroid/content/pm/ShortcutInfo;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private final drawBaseIcon(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Z)V
    .locals 0

    if-eqz p3, :cond_0

    iget-object p3, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->defaultIcon:Landroid/graphics/drawable/Drawable;

    if-eqz p3, :cond_0

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->defaultIcon:Landroid/graphics/drawable/Drawable;

    :cond_0
    iget p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->iconSize:I

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p3, p0, p0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private final drawSmallIcon(Landroid/graphics/Canvas;Landroid/content/pm/ShortcutInfo;)V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    invoke-virtual {v1}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;

    const/4 v4, 0x0

    invoke-direct {v3, p2, p0, p1, v4}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;-><init>(Landroid/content/pm/ShortcutInfo;Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;Landroid/graphics/Canvas;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final getBaseIcon(Landroid/content/pm/ShortcutInfo;)Landroid/graphics/drawable/Drawable;
    .locals 2

    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->defaultIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->getSystemDefaultIcon()Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->getShortcutIcon(Landroid/content/pm/ShortcutInfo;)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->getSystemDefaultIcon()Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p0

    move-object v0, p0

    :cond_2
    :goto_0
    return-object v0
.end method

.method private final getShortcutInfo()Landroid/content/pm/ShortcutInfo;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->shortcutKey:Lcom/honeyspace/sdk/source/entity/ShortcutKey;

    invoke-interface {v0, p0}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->getShortcutInfo(Lcom/honeyspace/sdk/source/entity/ShortcutKey;)Landroid/content/pm/ShortcutInfo;

    move-result-object p0

    return-object p0
.end method

.method private final getSystemDefaultIcon()Landroid/graphics/drawable/BitmapDrawable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->systemDefaultIcon$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method public static synthetic updateIcon$default(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;ZLcom/honeyspace/sdk/source/entity/IconItem;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->updateIcon(ZLcom/honeyspace/sdk/source/entity/IconItem;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public clear()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/iconview/IconSupplier$DefaultImpls;->clear(Lcom/honeyspace/ui/common/iconview/IconSupplier;)V

    return-void
.end method

.method public get()Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->liveIconKey:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    if-eqz v0, :cond_1

    .line 3
    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v1

    .line 4
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->getType()Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->formatter()Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->liveIconLastUpdatedTime:Ljava/lang/String;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 6
    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->icon:Landroid/graphics/drawable/Drawable;

    return-object p0

    .line 7
    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v1

    const/4 v2, 0x0

    .line 8
    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->getBaseIcon(Landroid/content/pm/ShortcutInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-direct {p0, v2, v1, v3}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->createIcon(ZLandroid/content/pm/ShortcutInfo;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->icon:Landroid/graphics/drawable/Drawable;

    const-string v1, "currentDateTime"

    .line 9
    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->liveIconLastUpdatedTime:Ljava/lang/String;

    const-string v0, "icon updated due to Live icon changed"

    .line 10
    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 11
    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->icon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->get()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final updateIcon(ZLcom/honeyspace/sdk/source/entity/IconItem;)Lkotlinx/coroutines/Job;
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, p2, v4}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;-><init>(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;ZLcom/honeyspace/sdk/source/entity/IconItem;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method public updateIcon()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    .line 2
    invoke-static {p0, v2, v0, v1, v0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->updateIcon$default(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;ZLcom/honeyspace/sdk/source/entity/IconItem;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public updateIcon(Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 3
    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->updateIcon(ZLcom/honeyspace/sdk/source/entity/IconItem;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public updateIconSize(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->iconSize:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->updateIcon()V

    return-void
.end method
