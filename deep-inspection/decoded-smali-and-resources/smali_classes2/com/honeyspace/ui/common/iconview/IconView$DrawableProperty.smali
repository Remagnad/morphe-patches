.class public final Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/iconview/IconView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DrawableProperty"
.end annotation


# instance fields
.field private alpha:F

.field private animation:Landroid/animation/ObjectAnimator;

.field private drawable:Landroid/graphics/drawable/Drawable;

.field private scale:F


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;Landroid/animation/ObjectAnimator;FF)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->drawable:Landroid/graphics/drawable/Drawable;

    .line 3
    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->animation:Landroid/animation/ObjectAnimator;

    .line 4
    iput p3, p0, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->scale:F

    .line 5
    iput p4, p0, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->alpha:F

    return-void
.end method

.method public synthetic constructor <init>(Landroid/graphics/drawable/Drawable;Landroid/animation/ObjectAnimator;FFILkotlin/jvm/internal/f;)V
    .locals 1

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p6, p5, 0x4

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p6, :cond_1

    move p3, v0

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    move p4, v0

    .line 6
    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;-><init>(Landroid/graphics/drawable/Drawable;Landroid/animation/ObjectAnimator;FF)V

    return-void
.end method


# virtual methods
.method public final getAlpha()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->alpha:F

    return p0
.end method

.method public final getAnimation()Landroid/animation/ObjectAnimator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->animation:Landroid/animation/ObjectAnimator;

    return-object p0
.end method

.method public final getDrawable()Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->drawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final getScale()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->scale:F

    return p0
.end method

.method public final setAlpha(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->alpha:F

    return-void
.end method

.method public final setAnimation(Landroid/animation/ObjectAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->animation:Landroid/animation/ObjectAnimator;

    return-void
.end method

.method public final setDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->drawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public final setScale(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->scale:F

    return-void
.end method
