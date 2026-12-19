.class public final Lq6/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:F

.field public final synthetic h:F

.field public final synthetic i:F

.field public final synthetic j:F

.field public final synthetic k:F

.field public final synthetic l:F

.field public final synthetic m:F

.field public final synthetic n:Landroid/graphics/Matrix;

.field public final synthetic o:Lq6/j;


# direct methods
.method public constructor <init>(Lq6/j;FFFFFFFLandroid/graphics/Matrix;)V
    .locals 0

    iput-object p1, p0, Lq6/g;->o:Lq6/j;

    iput p2, p0, Lq6/g;->e:F

    iput p3, p0, Lq6/g;->h:F

    iput p4, p0, Lq6/g;->i:F

    iput p5, p0, Lq6/g;->j:F

    iput p6, p0, Lq6/g;->k:F

    iput p7, p0, Lq6/g;->l:F

    iput p8, p0, Lq6/g;->m:F

    iput-object p9, p0, Lq6/g;->n:Landroid/graphics/Matrix;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lq6/g;->o:Lq6/j;

    iget-object v1, v0, Lq6/j;->s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    const/4 v2, 0x0

    const v3, 0x3e4ccccd    # 0.2f

    iget v4, p0, Lq6/g;->e:F

    iget v5, p0, Lq6/g;->h:F

    invoke-static {v4, v5, v2, v3, p1}, Le6/a;->a(FFFFF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object v1, v0, Lq6/j;->s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iget v2, p0, Lq6/g;->j:F

    iget v3, p0, Lq6/g;->i:F

    sub-float v4, v2, v3

    mul-float/2addr v4, p1

    add-float/2addr v4, v3

    invoke-virtual {v1, v4}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setScaleX(F)V

    iget-object v1, v0, Lq6/j;->s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iget v3, p0, Lq6/g;->k:F

    sub-float/2addr v2, v3

    mul-float/2addr v2, p1

    add-float/2addr v2, v3

    invoke-virtual {v1, v2}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setScaleY(F)V

    iget v1, p0, Lq6/g;->m:F

    iget v2, p0, Lq6/g;->l:F

    invoke-static {v1, v2, p1, v2}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result v3

    iput v3, v0, Lq6/j;->p:F

    invoke-static {v1, v2, p1, v2}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result p1

    iget-object p0, p0, Lq6/g;->n:Landroid/graphics/Matrix;

    invoke-virtual {v0, p0, p1}, Lq6/j;->a(Landroid/graphics/Matrix;F)V

    iget-object p1, v0, Lq6/j;->s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    return-void
.end method
