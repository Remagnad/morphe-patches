.class public final Lcom/honeyspace/ui/common/util/CoordinateSystem$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/util/CoordinateSystem;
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
    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/CoordinateSystem$Companion;-><init>()V

    return-void
.end method

.method private final getDescendantCoordRelativeToAncestor(Landroid/view/View;Landroid/view/View;[F)F
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    move-object v1, p1

    :goto_0
    if-eq v1, p2, :cond_2

    if-eqz v1, :cond_2

    if-eq v1, p1, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getScrollX()I

    move-result v2

    int-to-float v2, v2

    neg-float v2, v2

    invoke-virtual {v1}, Landroid/view/View;->getScrollY()I

    move-result v3

    int-to-float v3, v3

    neg-float v3, v3

    invoke-direct {p0, p3, v2, v3}, Lcom/honeyspace/ui/common/util/CoordinateSystem$Companion;->offsetPoints([FFF)V

    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {v2, p3}, Landroid/graphics/Matrix;->mapPoints([F)V

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0, p3, v2, v3}, Lcom/honeyspace/ui/common/util/CoordinateSystem$Companion;->offsetPoints([FFF)V

    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v2

    mul-float/2addr v0, v2

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-nez v2, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.View"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/View;

    goto :goto_0

    :cond_2
    return v0
.end method

.method private final offsetPoints([FFF)V
    .locals 2

    const/4 p0, 0x0

    :goto_0
    array-length v0, p1

    if-ge p0, v0, :cond_0

    aget v0, p1, p0

    add-float/2addr v0, p2

    aput v0, p1, p0

    add-int/lit8 v0, p0, 0x1

    aget v1, p1, v0

    add-float/2addr v1, p3

    aput v1, p1, v0

    add-int/lit8 p0, p0, 0x2

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public final getDescendantRectRelativeToSelf(Landroid/view/View;[FLandroid/view/View;)Landroid/graphics/Rect;
    .locals 4

    const-string v0, "descendant"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "boundOnDescendant"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rootView"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p3, p2}, Lcom/honeyspace/ui/common/util/CoordinateSystem$Companion;->getDescendantCoordRelativeToAncestor(Landroid/view/View;Landroid/view/View;[F)F

    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    const/4 p1, 0x0

    aget p3, p2, p1

    const/4 v0, 0x2

    aget v1, p2, v0

    invoke-static {p3, v1}, Ljava/lang/Math;->min(FF)F

    move-result p3

    invoke-static {p3}, Ltm/a;->m0(F)I

    move-result p3

    iput p3, p0, Landroid/graphics/Rect;->left:I

    const/4 p3, 0x1

    aget v1, p2, p3

    const/4 v2, 0x3

    aget v3, p2, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v1}, Ltm/a;->m0(F)I

    move-result v1

    iput v1, p0, Landroid/graphics/Rect;->top:I

    aget p1, p2, p1

    aget v0, p2, v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p1}, Ltm/a;->m0(F)I

    move-result p1

    iput p1, p0, Landroid/graphics/Rect;->right:I

    aget p1, p2, p3

    aget p2, p2, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p1}, Ltm/a;->m0(F)I

    move-result p1

    iput p1, p0, Landroid/graphics/Rect;->bottom:I

    return-object p0
.end method
