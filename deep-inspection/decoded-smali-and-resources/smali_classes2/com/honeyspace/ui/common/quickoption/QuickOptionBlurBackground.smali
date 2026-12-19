.class public final Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;
.super Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground$Companion;
    }
.end annotation


# static fields
.field private static final BLUR_RADIUS:I = 0x5f

.field public static final Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground$Companion;


# instance fields
.field private final backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

.field private blurBg:Landroid/view/View;

.field private context:Landroid/content/Context;

.field private fullScreenShot:Landroid/graphics/Bitmap;

.field private height:I

.field private final tag:Ljava/lang/String;

.field private width:I

.field private final windowBounds$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/sdk/BackgroundUtils;)V
    .locals 1

    const-string v0, "backgroundUtils"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

    new-instance p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground$windowBounds$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground$windowBounds$2;-><init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->windowBounds$delegate:Lmm/d;

    const-string p1, "QuickOptionBlurBackground"

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->tag:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->context:Landroid/content/Context;

    return-object p0
.end method

.method private final apply(Landroid/graphics/drawable/BitmapDrawable;)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->blurBg:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setClipToOutline(Z)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->setBlurFilter(Landroid/graphics/drawable/BitmapDrawable;)V

    return-void

    :cond_0
    const-string p0, "blurBg"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getScreenShot(Landroid/graphics/Rect;II)Landroid/graphics/Bitmap;
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->fullScreenShot:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v3, p1, Landroid/graphics/Rect;->left:I

    iget v4, p1, Landroid/graphics/Rect;->top:I

    const-string v5, "height : "

    const-string v6, ", width:  + "

    const-string v7, ", captureRect.left: "

    invoke-static {v5, v1, v6, v2, v7}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", captureRect.top: "

    const-string v5, ", width: "

    invoke-static {v1, v3, v2, v4, v5}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", height: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget p0, p1, Landroid/graphics/Rect;->left:I

    iget p1, p1, Landroid/graphics/Rect;->top:I

    invoke-static {v0, p0, p1, p2, p3}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p1, "mFullScreenShot is null"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->windowBounds$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method private final init()V
    .locals 11

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->context:Landroid/content/Context;

    if-eqz v0, :cond_0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    const/16 v3, 0x3e8

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

    const/4 v4, 0x1

    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v6

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    invoke-interface/range {v1 .. v10}, Lcom/honeyspace/sdk/BackgroundUtils;->takeScreenshot(IIZLandroid/graphics/Rect;IIZIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->fullScreenShot:Landroid/graphics/Bitmap;

    return-void

    :cond_0
    const-string p0, "context"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final makeBlurBg()Landroid/view/View;
    .locals 1

    new-instance v0, Landroid/view/View;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->context:Landroid/content/Context;

    if-eqz p0, :cond_0

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_0
    const-string p0, "context"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final setBlurFilter(Landroid/graphics/drawable/BitmapDrawable;)V
    .locals 3

    new-instance v0, Landroid/view/SemBlurInfo$Builder;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/view/SemBlurInfo$Builder;-><init>(I)V

    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/SemBlurInfo$Builder;->setBitmap(Landroid/graphics/Bitmap;)Landroid/view/SemBlurInfo$Builder;

    const/16 p1, 0x5f

    invoke-virtual {v0, p1}, Landroid/view/SemBlurInfo$Builder;->setRadius(I)Landroid/view/SemBlurInfo$Builder;

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->blurBg:Landroid/view/View;

    const/4 v1, 0x0

    const-string v2, "blurBg"

    if-eqz p1, :cond_1

    invoke-virtual {v0}, Landroid/view/SemBlurInfo$Builder;->build()Landroid/view/SemBlurInfo;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->blurBg:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final takeScreenShot(Landroid/graphics/Rect;)Landroid/graphics/drawable/BitmapDrawable;
    .locals 2

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-direct {p0, p1, v0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->getScreenShot(Landroid/graphics/Rect;II)Landroid/graphics/Bitmap;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->context:Landroid/content/Context;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0

    :cond_0
    const-string p0, "context"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public addToParentView(Landroid/view/ViewGroup;II)V
    .locals 3

    const-string v0, "parent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "parent.context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->context:Landroid/content/Context;

    instance-of v0, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->context:Landroid/content/Context;

    if-eqz v2, :cond_0

    invoke-virtual {v0, v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    const-string p0, "context"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->makeBlurBg()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->blurBg:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->init()V

    iput p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->width:I

    iput p3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->height:I

    return-void

    :cond_2
    const-string p0, "blurBg"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public adjustCornerRadius(Landroid/view/ViewOutlineProvider;)V
    .locals 4

    const-string v0, "outlineProvider"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->blurBg:Landroid/view/View;

    const/4 v1, 0x0

    const-string v2, "blurBg"

    if-eqz v0, :cond_1

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/view/View;->setClipToOutline(Z)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->blurBg:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    return-void

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public applyBackground(Landroid/graphics/Rect;Z)V
    .locals 1

    const-string v0, "rect"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->takeScreenShot(Landroid/graphics/Rect;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p1

    if-eqz p2, :cond_0

    const/16 p2, 0x50

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/BitmapDrawable;->setGravity(I)V

    goto :goto_0

    :cond_0
    const/16 p2, 0x30

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/BitmapDrawable;->setGravity(I)V

    :goto_0
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->apply(Landroid/graphics/drawable/BitmapDrawable;)V

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;->tag:Ljava/lang/String;

    return-object p0
.end method
