.class public abstract Lbl/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Landroid/view/View;

.field public c:Landroid/widget/RelativeLayout;

.field public d:Landroid/view/View;

.field public final e:Landroid/graphics/Point;

.field public final f:Landroid/graphics/Point;

.field public final g:Landroid/graphics/Point;

.field public final h:Landroid/graphics/Point;

.field public final i:I

.field public j:I

.field public final k:I

.field public l:Z

.field public m:Z

.field public final n:I

.field public o:Lr6/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lbl/a;->e:Landroid/graphics/Point;

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lbl/a;->f:Landroid/graphics/Point;

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lbl/a;->g:Landroid/graphics/Point;

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lbl/a;->h:Landroid/graphics/Point;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lbl/a;->l:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lbl/a;->m:Z

    iput-object p1, p0, Lbl/a;->a:Landroid/content/Context;

    invoke-static {p1}, Lk9/c;->M(Landroid/content/Context;)F

    move-result v0

    invoke-static {p1, v0}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lbl/a;->i:I

    invoke-static {p1}, Lhk/y;->c(Landroid/content/Context;)I

    move-result v1

    sub-int/2addr v1, v0

    iput v1, p0, Lbl/a;->j:I

    invoke-static {p1}, Lhk/y;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {p1}, Lhk/y;->f(Landroid/content/Context;)I

    move-result v1

    add-int/2addr v1, v0

    iput v1, p0, Lbl/a;->k:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lbl/a;->n:I

    return-void
.end method


# virtual methods
.method public a(II)V
    .locals 4

    iget-boolean p1, p0, Lbl/a;->l:Z

    iget-object v0, p0, Lbl/a;->g:Landroid/graphics/Point;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lbl/a;->e:Landroid/graphics/Point;

    iget-object v1, p0, Lbl/a;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/view/View;->getX()F

    move-result v1

    float-to-int v1, v1

    iput v1, p1, Landroid/graphics/Point;->x:I

    iget-object v1, p0, Lbl/a;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v1

    float-to-int v1, v1

    iput v1, p1, Landroid/graphics/Point;->y:I

    iget v1, p1, Landroid/graphics/Point;->x:I

    if-nez v1, :cond_0

    iget v2, p1, Landroid/graphics/Point;->y:I

    if-nez v2, :cond_0

    const-string p0, "Edge.AbstractHandleDragViewState"

    const-string p1, "move : HandlerLayout is not yet initialized"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object v2, p0, Lbl/a;->f:Landroid/graphics/Point;

    iget v3, v2, Landroid/graphics/Point;->x:I

    sub-int/2addr v3, v1

    iput v3, v0, Landroid/graphics/Point;->x:I

    iget v1, v2, Landroid/graphics/Point;->y:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, p1

    iput v1, v0, Landroid/graphics/Point;->y:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lbl/a;->l:Z

    :cond_1
    iget-object p1, p0, Lbl/a;->h:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    sub-int/2addr p2, v0

    iput p2, p1, Landroid/graphics/Point;->y:I

    iget v0, p0, Lbl/a;->k:I

    if-ge p2, v0, :cond_2

    iput v0, p1, Landroid/graphics/Point;->y:I

    goto :goto_0

    :cond_2
    iget v1, p0, Lbl/a;->j:I

    add-int v2, v1, v0

    if-le p2, v2, :cond_3

    add-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Point;->y:I

    :cond_3
    :goto_0
    iget-object p0, p0, Lbl/a;->c:Landroid/widget/RelativeLayout;

    iget p1, p1, Landroid/graphics/Point;->y:I

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setY(F)V

    return-void
.end method

.method public final b()V
    .locals 4

    iget-object v0, p0, Lbl/a;->d:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget-object v1, p0, Lbl/a;->a:Landroid/content/Context;

    invoke-static {v1}, Lk9/c;->P(Landroid/content/Context;)I

    move-result v2

    invoke-static {v1, v2}, Lk9/c;->Q(Landroid/content/Context;I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v3

    iget v3, v3, Lhk/f;->c:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iget-object v2, p0, Lbl/a;->d:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lbl/a;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v2, p0, Lbl/a;->i:I

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {v1}, Lk9/c;->L(Landroid/content/Context;)F

    move-result v2

    invoke-static {v1}, Lk9/c;->M(Landroid/content/Context;)F

    move-result v3

    invoke-static {v1, v2, v3}, Lk9/c;->f0(Landroid/content/Context;FF)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget-object p0, p0, Lbl/a;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
