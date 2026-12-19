.class public final Lcom/honeyspace/ui/common/quickoption/ArrowView;
.super Landroid/view/View;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/ArrowView$Companion;
    }
.end annotation


# static fields
.field private static final ARROW_VERTICAL_OFFSET_PX:I = 0x2

.field public static final Companion:Lcom/honeyspace/ui/common/quickoption/ArrowView$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/ArrowView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/ArrowView$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/ArrowView;->Companion:Lcom/honeyspace/ui/common/quickoption/ArrowView$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private final createArrowDrawable(ZFFLcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;)Landroid/graphics/drawable/ShapeDrawable;
    .locals 2

    new-instance v0, Landroid/graphics/drawable/ShapeDrawable;

    xor-int/lit8 v1, p1, 0x1

    invoke-static {p2, p3, v1}, Lc5/a;->a(FFZ)Lc5/a;

    move-result-object p2

    invoke-direct {v0, p2}, Landroid/graphics/drawable/ShapeDrawable;-><init>(Landroid/graphics/drawable/shapes/Shape;)V

    invoke-virtual {v0}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object p2

    const-string p3, "arrowDrawable.paint"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    invoke-virtual {p4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;->getBackgroundColor()I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;->getForegroundColor()I

    move-result p1

    invoke-virtual {p4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;->getBackgroundColor()I

    move-result p3

    invoke-static {p1, p3}, Lr0/a;->h(II)I

    move-result p1

    :goto_0
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/honeyspace/ui/common/R$dimen;->popup_arrow_corner_radius:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    new-instance p1, Landroid/graphics/CornerPathEffect;

    int-to-float p0, p0

    invoke-direct {p1, p0}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    return-object v0
.end method

.method private final setArrowPosition(IIIZ)V
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x2

    if-eqz p4, :cond_1

    sub-int/2addr p2, v2

    goto :goto_1

    :cond_1
    move p2, v2

    :goto_1
    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iget p0, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eqz v1, :cond_2

    sub-int p1, p0, p1

    :cond_2
    div-int/2addr p3, v2

    sub-int/2addr p1, p3

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    return-void
.end method

.method private final setClipBounds(IIZ)V
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-eqz p3, :cond_0

    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3, v1, v0, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_0

    :cond_0
    new-instance p3, Landroid/graphics/Rect;

    sub-int/2addr p2, v0

    invoke-direct {p3, v1, v1, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    :goto_0
    invoke-virtual {p0, p3}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    return-void
.end method


# virtual methods
.method public final initView(IIIIZLcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;)V
    .locals 2

    const-string v0, "quickOptionColorUtils"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    int-to-float v0, p1

    int-to-float v1, p2

    invoke-direct {p0, p5, v0, v1, p6}, Lcom/honeyspace/ui/common/quickoption/ArrowView;->createArrowDrawable(ZFFLcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;)Landroid/graphics/drawable/ShapeDrawable;

    move-result-object p6

    invoke-virtual {p0, p6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-direct {p0, p1, p2, p5}, Lcom/honeyspace/ui/common/quickoption/ArrowView;->setClipBounds(IIZ)V

    invoke-direct {p0, p3, p4, p1, p5}, Lcom/honeyspace/ui/common/quickoption/ArrowView;->setArrowPosition(IIIZ)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/honeyspace/ui/common/R$dimen;->quick_option_popup_elevation:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setElevation(F)V

    return-void
.end method
