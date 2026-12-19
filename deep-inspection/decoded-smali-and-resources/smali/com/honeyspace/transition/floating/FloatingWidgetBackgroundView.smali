.class public final Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;
.super Landroid/view/View;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;
    }
.end annotation


# instance fields
.field private final backgroundProperties:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;

.field private final fallbackDrawable:Landroid/graphics/drawable/ColorDrawable;

.field private finalRadius:F

.field private final foregroundProperties:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;

.field private initialOutlineRadius:F

.field private isUsingFallback:Z

.field private originalBackground:Landroid/graphics/drawable/Drawable;

.field private originalForeground:Landroid/graphics/drawable/Drawable;

.field private outlineRadius:F

.field private sourceView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/ColorDrawable;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->fallbackDrawable:Landroid/graphics/drawable/ColorDrawable;

    new-instance p1, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;

    invoke-direct {p1}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->foregroundProperties:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;

    new-instance p1, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;

    invoke-direct {p1}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->backgroundProperties:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;

    new-instance p1, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$1;-><init>(Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/view/View;->setClipToOutline(Z)V

    return-void
.end method

.method public static final synthetic access$getOutlineRadius$p(Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;)F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->outlineRadius:F

    return p0
.end method

.method private final getMaxRadius(Landroid/graphics/drawable/Drawable;)F
    .locals 5

    instance-of p0, p1, Landroid/graphics/drawable/GradientDrawable;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    check-cast p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/GradientDrawable;->getCornerRadius()F

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/drawable/GradientDrawable;->getCornerRadii()[F

    move-result-object p1

    if-eqz p1, :cond_4

    array-length v1, p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    if-eqz v1, :cond_2

    const/4 p1, 0x0

    goto :goto_2

    :cond_2
    aget v1, p1, v3

    new-instance v3, Lan/c;

    array-length v4, p1

    add-int/lit8 v4, v4, -0x1

    invoke-direct {v3, v2, v4}, Lan/c;-><init>(II)V

    invoke-virtual {v3}, Lan/a;->u()Lan/b;

    move-result-object v2

    :goto_1
    iget-boolean v3, v2, Lan/b;->i:Z

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Lan/b;->a()I

    move-result v3

    aget v3, p1, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_1

    :cond_3
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    :goto_2
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    :cond_4
    invoke-static {p0, v0}, Ljava/lang/Float;->max(FF)F

    move-result p0

    return p0
.end method

.method private final getOutlineRadius(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;Landroid/view/View;)F
    .locals 0

    invoke-interface {p1}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;->hasEnforcedCornerRadius()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-interface {p1}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;->getEnforcedCornerRadius()F

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getOutlineProvider()Landroid/view/ViewOutlineProvider;

    move-result-object p0

    instance-of p0, p0, Landroid/widget/RemoteViews$RemoteViewOutlineProvider;

    if-eqz p0, :cond_1

    invoke-virtual {p2}, Landroid/view/View;->getClipToOutline()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p2}, Landroid/view/View;->getOutlineProvider()Landroid/view/ViewOutlineProvider;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type android.widget.RemoteViews.RemoteViewOutlineProvider"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/RemoteViews$RemoteViewOutlineProvider;

    invoke-virtual {p0}, Landroid/widget/RemoteViews$RemoteViewOutlineProvider;->getRadius()F

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private final isSupportedDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 0

    instance-of p0, p1, Landroid/graphics/drawable/ColorDrawable;

    if-nez p0, :cond_1

    instance-of p0, p1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz p0, :cond_0

    check-cast p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/GradientDrawable;->getShape()I

    move-result p0

    if-nez p0, :cond_0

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

.method private final isUninitialized()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->sourceView:Landroid/view/View;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public final finish()V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->isUninitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->originalForeground:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->sourceView:Landroid/view/View;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1, v0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->originalBackground:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_4

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->sourceView:Landroid/view/View;

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public final getMaximumRadius()F
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->isUninitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->initialOutlineRadius:F

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->originalForeground:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->getMaxRadius(Landroid/graphics/drawable/Drawable;)F

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->originalBackground:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, v2}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->getMaxRadius(Landroid/graphics/drawable/Drawable;)F

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Float;->max(FF)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Float;->max(FF)F

    move-result p0

    :goto_0
    return p0
.end method

.method public final init(Landroid/view/View;Landroid/view/View;FI)V
    .locals 2

    const-string v0, "widgetView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backgroundView"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput p3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->finalRadius:F

    iput-object p2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->sourceView:Landroid/view/View;

    check-cast p1, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->getOutlineRadius(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;Landroid/view/View;)F

    move-result p1

    iput p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->initialOutlineRadius:F

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->isUsingFallback:Z

    invoke-virtual {p2}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->isSupportedDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p3

    const/4 v0, 0x0

    if-eqz p3, :cond_4

    invoke-virtual {p2}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->originalForeground:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->foregroundProperties:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p3

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    goto :goto_0

    :cond_0
    move-object p3, v0

    :goto_0
    invoke-virtual {v1, p3}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;->init(Landroid/graphics/drawable/Drawable;)V

    iget-object p3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->foregroundProperties:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;

    invoke-virtual {p3}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;->getMDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p0, p3}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    iget-object p3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->originalForeground:Landroid/graphics/drawable/Drawable;

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p3

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    goto :goto_1

    :cond_1
    move-object p3, v0

    :goto_1
    if-nez p3, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p3, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :goto_2
    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->sourceView:Landroid/view/View;

    if-nez v1, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v1, p3}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_4
    :goto_3
    invoke-virtual {p2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->isSupportedDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p3

    if-eqz p3, :cond_9

    invoke-virtual {p2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->originalBackground:Landroid/graphics/drawable/Drawable;

    iget-object p3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->backgroundProperties:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p2

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    goto :goto_4

    :cond_5
    move-object p2, v0

    :goto_4
    invoke-virtual {p3, p2}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;->init(Landroid/graphics/drawable/Drawable;)V

    iget-object p2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->backgroundProperties:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;

    invoke-virtual {p2}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;->getMDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->originalBackground:Landroid/graphics/drawable/Drawable;

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p2

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_6
    if-nez v0, :cond_7

    goto :goto_5

    :cond_7
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :goto_5
    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->sourceView:Landroid/view/View;

    if-nez p0, :cond_8

    goto :goto_6

    :cond_8
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_6

    :cond_9
    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->originalForeground:Landroid/graphics/drawable/Drawable;

    if-nez p1, :cond_a

    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->fallbackDrawable:Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p1, p4}, Landroid/graphics/drawable/ColorDrawable;->setColor(I)V

    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->fallbackDrawable:Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->isUsingFallback:Z

    :cond_a
    :goto_6
    return-void
.end method

.method public final recycle()V
    .locals 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->sourceView:Landroid/view/View;

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->originalForeground:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->originalBackground:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    iput v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->outlineRadius:F

    iput v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->finalRadius:F

    invoke-virtual {p0, v0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final update(FF)V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->isUninitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->initialOutlineRadius:F

    iget v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->finalRadius:F

    invoke-static {v1, v0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->outlineRadius:F

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->foregroundProperties:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;

    invoke-virtual {v0, v1, p1}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;->updateDrawable(FF)V

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->backgroundProperties:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;

    iget v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->finalRadius:F

    invoke-virtual {v0, v1, p1}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$DrawableProperties;->updateDrawable(FF)V

    iget-boolean p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->isUsingFallback:Z

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {p0, p2}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method
