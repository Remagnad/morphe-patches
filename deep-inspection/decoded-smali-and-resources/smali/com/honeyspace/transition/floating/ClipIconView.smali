.class public Lcom/honeyspace/transition/floating/ClipIconView;
.super Landroid/view/View;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/transition/floating/ClipPathView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/floating/ClipIconView$Companion;
    }
.end annotation


# static fields
.field private static final COLOR_THEME_ENABLED:I = 0x1

.field public static final Companion:Lcom/honeyspace/transition/floating/ClipIconView$Companion;

.field private static final EXTRACT_COLOR_MIN_DISTANCE:I = 0x1

.field private static final ICON_BACKGROUND_COLOR_EXTRACT_RATIO:F = 0.05f

.field private static final ICON_SIZE_FACTOR_AMBIENT2:F = 0.020833334f

.field private static final LIMIT_SHADOW_SIZE:I = 0x3e8

.field private static final OFFSET_RATIO_FOR_ICON_POSITION_ON_SHADOW:F = 0.020000001f

.field private static final PAINT_FOR_NIGHT_LAYER:Landroid/graphics/Paint;

.field private static final SCALE_FOR_ICON_POSITION_ON_SHADOW:F = 0.96000004f


# instance fields
.field private adaptiveBackground:Landroid/graphics/drawable/Drawable;

.field private adaptiveForeground:Landroid/graphics/drawable/Drawable;

.field private final blurSizeOutline:I

.field private clipPath:Landroid/graphics/Path;

.field private dp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

.field private final endRevealRect:Landroid/graphics/Rect;

.field private fakeAdaptiveAnimAllowed:Z

.field private final finalDrawableBounds:Landroid/graphics/Rect;

.field private final globalSettingDataSource$delegate:Lmm/d;

.field private isAdaptiveAnim:Z

.field private isNightMode:Z

.field private final isRtl:Z

.field private isShadowApplied:Z

.field private needNightLayer:Z

.field private offsetXForIconPosition:F

.field private offsetYForIconPosition:F

.field private final outline:Landroid/graphics/Rect;

.field private revealAnimator:Landroid/animation/ValueAnimator;

.field private final sTmpRect:Landroid/graphics/Rect;

.field private final startRevealRect:Landroid/graphics/Rect;

.field private taskCornerRadius:F


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/transition/floating/ClipIconView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/floating/ClipIconView$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/floating/ClipIconView;->Companion:Lcom/honeyspace/transition/floating/ClipIconView$Companion;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    const-string v1, "#19000000"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    sput-object v0, Lcom/honeyspace/transition/floating/ClipIconView;->PAINT_FOR_NIGHT_LAYER:Landroid/graphics/Paint;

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

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/transition/floating/ClipIconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/f;)V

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

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/transition/floating/ClipIconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 5
    new-instance p2, Lcom/honeyspace/transition/floating/ClipIconView$globalSettingDataSource$2;

    invoke-direct {p2, p1}, Lcom/honeyspace/transition/floating/ClipIconView$globalSettingDataSource$2;-><init>(Landroid/content/Context;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->globalSettingDataSource$delegate:Lmm/d;

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->isRtl:Z

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/honeyspace/transition/R$dimen;->blur_size_medium_outline:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->blurSizeOutline:I

    .line 8
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->startRevealRect:Landroid/graphics/Rect;

    .line 9
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->endRevealRect:Landroid/graphics/Rect;

    .line 10
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->outline:Landroid/graphics/Rect;

    .line 11
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->finalDrawableBounds:Landroid/graphics/Rect;

    .line 12
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->sTmpRect:Landroid/graphics/Rect;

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
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/transition/floating/ClipIconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static final synthetic access$getOutline$p(Lcom/honeyspace/transition/floating/ClipIconView;)Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->outline:Landroid/graphics/Rect;

    return-object p0
.end method

.method public static final synthetic access$getTaskCornerRadius$p(Lcom/honeyspace/transition/floating/ClipIconView;)F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->taskCornerRadius:F

    return p0
.end method

.method public static final synthetic access$setRevealAnimator$p(Lcom/honeyspace/transition/floating/ClipIconView;Landroid/animation/ValueAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->revealAnimator:Landroid/animation/ValueAnimator;

    return-void
.end method

.method private final getCommonOuterColor(Landroid/graphics/Bitmap;II)I
    .locals 3

    int-to-float p0, p2

    const v0, 0x3d4ccccd    # 0.05f

    mul-float/2addr p0, v0

    float-to-int p0, p0

    const/4 v0, 0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    div-int/lit8 v0, p3, 0x2

    invoke-virtual {p1, p0, v0}, Landroid/graphics/Bitmap;->getColor(II)Landroid/graphics/Color;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Color;->toArgb()I

    move-result v1

    sub-int v2, p2, p0

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Bitmap;->getColor(II)Landroid/graphics/Color;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Color;->toArgb()I

    move-result v0

    div-int/lit8 p2, p2, 0x2

    sub-int/2addr p3, p0

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Bitmap;->getColor(II)Landroid/graphics/Color;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Color;->toArgb()I

    move-result p0

    if-eq v1, v0, :cond_1

    if-ne v1, p0, :cond_0

    goto :goto_0

    :cond_0
    move v1, p0

    :cond_1
    :goto_0
    return v1
.end method

.method private final getGlobalSettingDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->globalSettingDataSource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-object p0
.end method

.method private final isShadowApplied(Landroid/graphics/drawable/Drawable;)Z
    .locals 2

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p1

    const/4 v0, 0x1

    if-gt v0, p1, :cond_0

    const/16 v1, 0x3e9

    if-ge p1, v1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    move p1, p0

    :goto_0
    if-eqz p1, :cond_1

    move p0, v0

    :cond_1
    return p0
.end method

.method private final isValidBitmap(Landroid/graphics/Bitmap;)Z
    .locals 0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    if-lez p0, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final makeFakeAdaptiveIconDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 4

    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/floating/ClipIconView;->isValidBitmap(Landroid/graphics/Bitmap;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->asShared()Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-direct {p0, v0, v2, v3}, Lcom/honeyspace/transition/floating/ClipIconView;->getCommonOuterColor(Landroid/graphics/Bitmap;II)I

    move-result v0

    invoke-direct {v1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 v0, 0x0

    if-nez v1, :cond_1

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    :cond_1
    iput-object v1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->adaptiveBackground:Landroid/graphics/drawable/Drawable;

    if-nez p1, :cond_2

    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    :cond_2
    iput-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->adaptiveForeground:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method private final setBackgroundDrawableBounds(FZ)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->sTmpRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->finalDrawableBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    iget-object v1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->sTmpRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, p1}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->scaleRectAboutCenter(Landroid/graphics/Rect;F)V

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->sTmpRect:Landroid/graphics/Rect;

    iget-object v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->finalDrawableBounds:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int p1, v0

    iget v0, p2, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2, p1, v0}, Landroid/graphics/Rect;->offsetTo(II)V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->sTmpRect:Landroid/graphics/Rect;

    iget v0, p2, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->finalDrawableBounds:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    mul-float/2addr v1, p1

    float-to-int p1, v1

    invoke-virtual {p2, v0, p1}, Landroid/graphics/Rect;->offsetTo(II)V

    :goto_0
    iget-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->adaptiveBackground:Landroid/graphics/drawable/Drawable;

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->sTmpRect:Landroid/graphics/Rect;

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :goto_1
    return-void
.end method

.method private final setupCanvasForIconPositionOnShadow(Landroid/graphics/Canvas;)V
    .locals 1

    iget v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->offsetXForIconPosition:F

    iget p0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->offsetYForIconPosition:F

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->translate(FF)V

    const p0, 0x3f75c290    # 0.96000004f

    invoke-virtual {p1, p0, p0}, Landroid/graphics/Canvas;->scale(FF)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 2

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->clipPath:Landroid/graphics/Path;

    if-eqz v1, :cond_0

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    :cond_0
    iget-boolean v1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->isShadowApplied:Z

    if-eqz v1, :cond_1

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/floating/ClipIconView;->setupCanvasForIconPositionOnShadow(Landroid/graphics/Canvas;)V

    :cond_1
    invoke-super {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    iget-object v1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->adaptiveBackground:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_2

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->adaptiveForeground:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_3

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_3
    iget-boolean p0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->needNightLayer:Z

    if-eqz p0, :cond_4

    sget-object p0, Lcom/honeyspace/transition/floating/ClipIconView;->PAINT_FOR_NIGHT_LAYER:Landroid/graphics/Paint;

    invoke-virtual {p1, p0}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    :cond_4
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public final endReveal()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->revealAnimator:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->end()V

    :cond_0
    return-void
.end method

.method public final init(Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;)V
    .locals 1

    const-string v0, "dp"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->dp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    return-void
.end method

.method public final recycle()V
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->isAdaptiveAnim:Z

    iput-object v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->adaptiveForeground:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->adaptiveBackground:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->clipPath:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->finalDrawableBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->setEmpty()V

    iget-object v2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->revealAnimator:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    iput-object v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->revealAnimator:Landroid/animation/ValueAnimator;

    const/4 v0, 0x0

    iput v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->taskCornerRadius:F

    iget-object v2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->outline:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->setEmpty()V

    iput-boolean v1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->isShadowApplied:Z

    iput v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->offsetXForIconPosition:F

    iput v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->offsetYForIconPosition:F

    return-void
.end method

.method public setClipPath(Landroid/graphics/Path;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->clipPath:Landroid/graphics/Path;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setIcon(Landroid/graphics/drawable/Drawable;ILandroid/view/ViewGroup$MarginLayoutParams;ZZZZ)V
    .locals 7

    const-string v0, "lp"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    iput-boolean v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->isNightMode:Z

    iput-boolean p5, p0, Lcom/honeyspace/transition/floating/ClipIconView;->isAdaptiveAnim:Z

    if-eqz v0, :cond_2

    if-eqz p5, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/ClipIconView;->getGlobalSettingDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getCOLOR_THEME_APP_ICON()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, v2, :cond_2

    :goto_1
    move v0, v2

    goto :goto_2

    :cond_2
    move v0, v3

    :goto_2
    iput-boolean v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->needNightLayer:Z

    iput-boolean p6, p0, Lcom/honeyspace/transition/floating/ClipIconView;->fakeAdaptiveAnimAllowed:Z

    if-nez p5, :cond_4

    if-eqz p6, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_b

    :cond_4
    :goto_3
    if-eqz p5, :cond_7

    const-string p5, "null cannot be cast to non-null type android.graphics.drawable.AdaptiveIconDrawable"

    invoke-static {p1, p5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object p5, p1

    check-cast p5, Landroid/graphics/drawable/AdaptiveIconDrawable;

    invoke-virtual {p5}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p6

    if-nez p6, :cond_5

    new-instance p6, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p6, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    :cond_5
    iput-object p6, p0, Lcom/honeyspace/transition/floating/ClipIconView;->adaptiveBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p5}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object p5

    if-nez p5, :cond_6

    new-instance p5, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p5, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    :cond_6
    iput-object p5, p0, Lcom/honeyspace/transition/floating/ClipIconView;->adaptiveForeground:Landroid/graphics/drawable/Drawable;

    goto :goto_4

    :cond_7
    invoke-direct {p0, p1}, Lcom/honeyspace/transition/floating/ClipIconView;->makeFakeAdaptiveIconDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_4
    iget p5, p3, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iget p6, p3, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/floating/ClipIconView;->isShadowApplied(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->isShadowApplied:Z

    int-to-float p1, p6

    const v0, 0x3ca3d70b    # 0.020000001f

    mul-float v1, p1, v0

    iput v1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->offsetXForIconPosition:F

    int-to-float v1, p5

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->offsetYForIconPosition:F

    iget-object v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->finalDrawableBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v3, v3, p6, p5}, Landroid/graphics/Rect;->set(IIII)V

    if-eqz p7, :cond_8

    iget p7, p0, Lcom/honeyspace/transition/floating/ClipIconView;->blurSizeOutline:I

    div-int/lit8 p7, p7, 0x2

    goto :goto_5

    :cond_8
    move p7, v3

    :goto_5
    iget-object v0, p0, Lcom/honeyspace/transition/floating/ClipIconView;->finalDrawableBounds:Landroid/graphics/Rect;

    sub-int/2addr p2, p7

    invoke-virtual {v0, p2, p2}, Landroid/graphics/Rect;->inset(II)V

    iget-object p2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->adaptiveForeground:Landroid/graphics/drawable/Drawable;

    if-nez p2, :cond_9

    goto :goto_6

    :cond_9
    iget-object p7, p0, Lcom/honeyspace/transition/floating/ClipIconView;->finalDrawableBounds:Landroid/graphics/Rect;

    invoke-virtual {p2, p7}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :goto_6
    iget-object p2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->adaptiveBackground:Landroid/graphics/drawable/Drawable;

    if-nez p2, :cond_a

    goto :goto_7

    :cond_a
    iget-object p7, p0, Lcom/honeyspace/transition/floating/ClipIconView;->finalDrawableBounds:Landroid/graphics/Rect;

    invoke-virtual {p2, p7}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :goto_7
    iget-object p2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->startRevealRect:Landroid/graphics/Rect;

    invoke-virtual {p2, v3, v3, p6, p5}, Landroid/graphics/Rect;->set(IIII)V

    sget-object p2, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    iget-object p7, p0, Lcom/honeyspace/transition/floating/ClipIconView;->startRevealRect:Landroid/graphics/Rect;

    sget-object v0, Lcom/honeyspace/transition/floating/IconShape;->Companion:Lcom/honeyspace/transition/floating/IconShape$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/transition/floating/IconShape$Companion;->getNormalizationScale()F

    move-result v0

    invoke-virtual {p2, p7, v0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->scaleRectAboutCenter(Landroid/graphics/Rect;F)V

    iget-object p2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->dp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    const/4 p7, 0x0

    const-string v0, "dp"

    if-eqz p2, :cond_12

    invoke-virtual {p2}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape()Z

    move-result p2

    if-eqz p2, :cond_c

    iget p2, p3, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iget v4, p3, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/honeyspace/transition/floating/ClipIconView;->dp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    if-eqz v5, :cond_b

    invoke-virtual {v5}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->getAspectRatio()F

    move-result v5

    mul-float/2addr v5, v4

    float-to-int v4, v5

    invoke-static {p2, v4}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p3, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    goto :goto_8

    :cond_b
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p7

    :cond_c
    iget p2, p3, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iget v4, p3, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/honeyspace/transition/floating/ClipIconView;->dp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    if-eqz v5, :cond_11

    invoke-virtual {v5}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->getAspectRatio()F

    move-result v5

    mul-float/2addr v5, v4

    float-to-int v4, v5

    invoke-static {p2, v4}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p3, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    :goto_8
    iget-boolean p2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->isRtl:Z

    if-eqz p2, :cond_e

    iget-object p2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->dp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    if-eqz p2, :cond_d

    invoke-virtual {p2}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->getWidth()I

    move-result p2

    invoke-virtual {p3}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v4

    sub-int/2addr p2, v4

    iget v4, p3, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    sub-int/2addr p2, v4

    goto :goto_9

    :cond_d
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p7

    :cond_e
    iget p2, p3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    :goto_9
    iget v4, p3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v5, p3, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    add-int/2addr v5, p2

    iget v6, p3, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    add-int/2addr v6, v4

    invoke-virtual {p0, p2, v4, v5, v6}, Landroid/view/View;->layout(IIII)V

    iget p2, p3, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    int-to-float p2, p2

    div-float/2addr p2, v1

    iget v1, p3, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    int-to-float v1, v1

    div-float/2addr v1, p1

    invoke-static {p2, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    if-eqz p4, :cond_f

    iget-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->outline:Landroid/graphics/Rect;

    invoke-virtual {p1, v3, v3, p6, p5}, Landroid/graphics/Rect;->set(IIII)V

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_a

    :cond_f
    iget-object p2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->outline:Landroid/graphics/Rect;

    iget p4, p3, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iget p5, p3, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-virtual {p2, v3, v3, p4, p5}, Landroid/graphics/Rect;->set(IIII)V

    :goto_a
    iget-object p2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->dp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    if-eqz p2, :cond_10

    invoke-virtual {p2}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape()Z

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/floating/ClipIconView;->setBackgroundDrawableBounds(FZ)V

    iget-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->endRevealRect:Landroid/graphics/Rect;

    iget p2, p3, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iget p3, p3, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-virtual {p1, v3, v3, p2, p3}, Landroid/graphics/Rect;->set(IIII)V

    new-instance p1, Lcom/honeyspace/transition/floating/ClipIconView$setIcon$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/transition/floating/ClipIconView$setIcon$1;-><init>(Lcom/honeyspace/transition/floating/ClipIconView;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    :goto_b
    invoke-virtual {p0, v2}, Landroid/view/View;->setClipToOutline(Z)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    invoke-virtual {p0}, Landroid/view/View;->invalidateOutline()V

    return-void

    :cond_10
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p7

    :cond_11
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p7

    :cond_12
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p7
.end method

.method public final update(Landroid/graphics/RectF;FFFZLandroid/view/View;)V
    .locals 9

    const-string v0, "rect"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "container"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget-boolean v1, p0, Lcom/honeyspace/transition/floating/ClipIconView;->isRtl:Z

    if-eqz v1, :cond_1

    iget v1, p1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/honeyspace/transition/floating/ClipIconView;->dp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    sub-int/2addr v2, v3

    goto :goto_0

    :cond_0
    const-string p0, "dp"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    iget v1, p1, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v2

    :goto_0
    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget v2, p1, Landroid/graphics/RectF;->top:F

    iget v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    int-to-float v3, v3

    sub-float/2addr v2, v3

    invoke-virtual {p6, v1}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {p6, v2}, Landroid/view/View;->setTranslationY(F)V

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v8, v0

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    div-float/2addr v0, v8

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v1, v8

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {v0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, v0

    invoke-virtual/range {v1 .. v8}, Lcom/honeyspace/transition/floating/ClipIconView;->update$transition_release(Landroid/graphics/RectF;FFFZFF)V

    const/4 p0, 0x0

    invoke-virtual {p6, p0}, Landroid/view/View;->setPivotX(F)V

    invoke-virtual {p6, p0}, Landroid/view/View;->setPivotY(F)V

    invoke-virtual {p6, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p6, v0}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {p6}, Landroid/view/View;->invalidate()V

    :cond_3
    :goto_1
    return-void
.end method

.method public final update$transition_release(Landroid/graphics/RectF;FFFZFF)V
    .locals 14

    move-object v6, p0

    move/from16 v0, p2

    move/from16 v1, p3

    const-string v2, "rect"

    move-object v3, p1

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz p5, :cond_0

    const/high16 v4, 0x41200000    # 10.0f

    move v12, v4

    goto :goto_0

    :cond_0
    move v12, v2

    :goto_0
    sget-object v4, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v8

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    sget-object v5, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v13

    move-object v7, v4

    move/from16 v9, p3

    invoke-virtual/range {v7 .. v13}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->mapToRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7, v2}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->boundToRange(FFF)F

    move-result v7

    iget-object v2, v6, Lcom/honeyspace/transition/floating/ClipIconView;->dp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    const/4 v8, 0x0

    const-string v9, "dp"

    if-eqz v2, :cond_c

    invoke-virtual {v2}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v6, Lcom/honeyspace/transition/floating/ClipIconView;->outline:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float v3, v3, p6

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->right:I

    goto :goto_1

    :cond_1
    iget-object v2, v6, Lcom/honeyspace/transition/floating/ClipIconView;->outline:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float v3, v3, p6

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->bottom:I

    :goto_1
    div-float v2, p4, p6

    iput v2, v6, Lcom/honeyspace/transition/floating/ClipIconView;->taskCornerRadius:F

    iget-boolean v2, v6, Lcom/honeyspace/transition/floating/ClipIconView;->isAdaptiveAnim:Z

    if-nez v2, :cond_2

    iget-boolean v2, v6, Lcom/honeyspace/transition/floating/ClipIconView;->fakeAdaptiveAnimAllowed:Z

    if-eqz v2, :cond_9

    :cond_2
    if-nez p5, :cond_4

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_4

    iget-object v0, v6, Lcom/honeyspace/transition/floating/ClipIconView;->revealAnimator:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_3

    sget-object v0, Lcom/honeyspace/transition/floating/IconShape;->Companion:Lcom/honeyspace/transition/floating/IconShape$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/transition/floating/IconShape$Companion;->getShape()Lcom/honeyspace/transition/floating/IconShape;

    move-result-object v0

    iget-object v2, v6, Lcom/honeyspace/transition/floating/ClipIconView;->startRevealRect:Landroid/graphics/Rect;

    iget-object v3, v6, Lcom/honeyspace/transition/floating/ClipIconView;->outline:Landroid/graphics/Rect;

    iget v4, v6, Lcom/honeyspace/transition/floating/ClipIconView;->taskCornerRadius:F

    const/4 v5, 0x1

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/transition/floating/IconShape;->createRevealAnimator(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;FZ)Landroid/animation/Animator;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.animation.ValueAnimator"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/animation/ValueAnimator;

    iput-object v0, v6, Lcom/honeyspace/transition/floating/ClipIconView;->revealAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/honeyspace/transition/floating/ClipIconView$update$1$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/transition/floating/ClipIconView$update$1$1;-><init>(Lcom/honeyspace/transition/floating/ClipIconView;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->pause()V

    :cond_3
    iget-object v0, v6, Lcom/honeyspace/transition/floating/ClipIconView;->revealAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_4

    invoke-virtual {v0, v7}, Landroid/animation/ValueAnimator;->setCurrentFraction(F)V

    :cond_4
    iget-object v0, v6, Lcom/honeyspace/transition/floating/ClipIconView;->dp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, v6, Lcom/honeyspace/transition/floating/ClipIconView;->outline:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    goto :goto_2

    :cond_5
    iget-object v0, v6, Lcom/honeyspace/transition/floating/ClipIconView;->outline:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    :goto_2
    int-to-float v0, v0

    div-float v0, v0, p7

    iget-boolean v1, v6, Lcom/honeyspace/transition/floating/ClipIconView;->isAdaptiveAnim:Z

    if-nez v1, :cond_6

    if-eqz p5, :cond_7

    :cond_6
    iget-object v1, v6, Lcom/honeyspace/transition/floating/ClipIconView;->dp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape()Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/transition/floating/ClipIconView;->setBackgroundDrawableBounds(FZ)V

    :cond_7
    iget-object v0, v6, Lcom/honeyspace/transition/floating/ClipIconView;->sTmpRect:Landroid/graphics/Rect;

    iget-object v1, v6, Lcom/honeyspace/transition/floating/ClipIconView;->finalDrawableBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    iget-object v0, v6, Lcom/honeyspace/transition/floating/ClipIconView;->sTmpRect:Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Rect;->offset(II)V

    iget-object v0, v6, Lcom/honeyspace/transition/floating/ClipIconView;->adaptiveForeground:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_8

    goto :goto_3

    :cond_8
    iget-object v1, v6, Lcom/honeyspace/transition/floating/ClipIconView;->sTmpRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :cond_9
    :goto_3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    invoke-virtual {p0}, Landroid/view/View;->invalidateOutline()V

    return-void

    :cond_a
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_b
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_c
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8
.end method
