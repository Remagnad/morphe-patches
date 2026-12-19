.class public final synthetic Lhj/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/animation/ValueAnimator;

.field public final synthetic i:Lhj/z;

.field public final synthetic j:I

.field public final synthetic k:F


# direct methods
.method public synthetic constructor <init>(ILandroid/animation/ValueAnimator;Lhj/z;IF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lhj/b;->e:I

    iput-object p2, p0, Lhj/b;->h:Landroid/animation/ValueAnimator;

    iput-object p3, p0, Lhj/b;->i:Lhj/z;

    iput p4, p0, Lhj/b;->j:I

    iput p5, p0, Lhj/b;->k:F

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    const-string v0, "this$0"

    iget-object v1, p0, Lhj/b;->i:Lhj/z;

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    iget v0, p0, Lhj/b;->e:I

    iget-object v2, p0, Lhj/b;->h:Landroid/animation/ValueAnimator;

    if-ne v0, p1, :cond_0

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v3

    invoke-virtual {p1, v3}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p1

    :goto_0
    iget-object v3, v1, Lhj/z;->o:Landroid/view/View;

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    goto :goto_1

    :cond_1
    move-object v3, v4

    :goto_1
    if-nez v3, :cond_2

    goto :goto_2

    :cond_2
    iget v5, p0, Lhj/b;->k:F

    mul-float/2addr v5, p1

    float-to-int p1, v5

    iget p0, p0, Lhj/b;->j:I

    sub-int/2addr p0, p1

    iput p0, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    :goto_2
    iget-object p0, v1, Lhj/z;->o:Landroid/view/View;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_3
    const/4 p0, 0x2

    if-ne v0, p0, :cond_8

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p0

    iget-object p1, v1, Lhj/z;->n:Lej/a;

    if-eqz p1, :cond_4

    iget-object p1, p1, Lej/a;->q:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    goto :goto_3

    :cond_4
    move-object p1, v4

    :goto_3
    if-nez p1, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {p1, p0}, Landroid/view/View;->setAlpha(F)V

    :goto_4
    iget-object p1, v1, Lhj/z;->n:Lej/a;

    if-eqz p1, :cond_6

    iget-object v4, p1, Lej/a;->m:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    :cond_6
    if-nez v4, :cond_7

    goto :goto_5

    :cond_7
    invoke-virtual {v4, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_8
    :goto_5
    return-void
.end method
