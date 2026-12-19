.class public final synthetic Lhc/j0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

.field public final synthetic h:I

.field public final synthetic i:Landroid/graphics/Point;

.field public final synthetic j:I

.field public final synthetic k:I

.field public final synthetic l:I

.field public final synthetic m:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/common/CellLayout$LayoutParams;ILandroid/graphics/Point;IIILandroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhc/j0;->e:Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    iput p2, p0, Lhc/j0;->h:I

    iput-object p3, p0, Lhc/j0;->i:Landroid/graphics/Point;

    iput p4, p0, Lhc/j0;->j:I

    iput p5, p0, Lhc/j0;->k:I

    iput p6, p0, Lhc/j0;->l:I

    iput-object p7, p0, Lhc/j0;->m:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    sget v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->w:I

    iget-object v0, p0, Lhc/j0;->e:Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    const-string v1, "$lp"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lhc/j0;->i:Landroid/graphics/Point;

    const-string v2, "$target"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lhc/j0;->m:Landroid/view/View;

    const-string v3, "$view"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "it"

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    const-string v3, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/4 v3, 0x1

    int-to-float v3, v3

    sub-float/2addr v3, p1

    iget v4, p0, Lhc/j0;->h:I

    int-to-float v4, v4

    mul-float/2addr v4, v3

    iget v5, v1, Landroid/graphics/Point;->x:I

    int-to-float v5, v5

    mul-float/2addr v5, p1

    add-float/2addr v5, v4

    float-to-int v4, v5

    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setX(I)V

    iget v4, p0, Lhc/j0;->j:I

    int-to-float v4, v4

    mul-float/2addr v4, v3

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    mul-float/2addr v1, p1

    add-float/2addr v1, v4

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setY(I)V

    iget v1, p0, Lhc/j0;->k:I

    int-to-float v1, v1

    mul-float/2addr v3, v1

    iget p0, p0, Lhc/j0;->l:I

    int-to-float p0, p0

    mul-float/2addr p1, p0

    add-float/2addr p1, v3

    float-to-int p0, p1

    iput p0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getX()I

    move-result p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getY()I

    move-result p1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getX()I

    move-result v1

    iget v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    add-int/2addr v1, v3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getY()I

    move-result v3

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    add-int/2addr v3, v0

    invoke-virtual {v2, p0, p1, v1, v3}, Landroid/view/View;->layout(IIII)V

    return-void
.end method
