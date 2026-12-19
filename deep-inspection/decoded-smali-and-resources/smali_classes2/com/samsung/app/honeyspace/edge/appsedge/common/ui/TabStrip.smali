.class public final Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public e:F

.field public h:F

.field public i:F

.field public j:F

.field public k:Landroid/graphics/Path;

.field public l:Landroid/graphics/Paint;

.field public m:I

.field public n:Loi/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 10

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attrs"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f070b59

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    iput p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->h:F

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    iput p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->e:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f070b56

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    iput p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->i:F

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->h:F

    add-float/2addr v0, p2

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->j:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0605bb

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->m:I

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->k:Landroid/graphics/Path;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->l:Landroid/graphics/Paint;

    iget p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->m:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->l:Landroid/graphics/Paint;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->l:Landroid/graphics/Paint;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    iget p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->h:F

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->l:Landroid/graphics/Paint;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iget p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->e:F

    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, p2, v0}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->l:Landroid/graphics/Paint;

    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    new-instance v0, Landroid/graphics/PathDashPathEffect;

    iget v2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->j:F

    sget-object v3, Landroid/graphics/PathDashPathEffect$Style;->ROTATE:Landroid/graphics/PathDashPathEffect$Style;

    invoke-direct {v0, p1, v2, v1, v3}, Landroid/graphics/PathDashPathEffect;-><init>(Landroid/graphics/Path;FFLandroid/graphics/PathDashPathEffect$Style;)V

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    new-instance p1, Loi/a;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, p1

    invoke-direct/range {v4 .. v9}, Loi/a;-><init>(IIIII)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->n:Loi/a;

    return-void
.end method


# virtual methods
.method public final getStyle()Loi/a;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->n:Loi/a;

    return-object p0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->k:Landroid/graphics/Path;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->l:Landroid/graphics/Paint;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public final onMeasure(II)V
    .locals 3

    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    int-to-float p1, p1

    iget p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->j:F

    div-float/2addr p1, p2

    float-to-int p1, p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    int-to-float p2, p2

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->j:F

    rem-float/2addr p2, v0

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->h:F

    cmpl-float p2, p2, v1

    int-to-float p1, p1

    mul-float/2addr v0, p1

    if-ltz p2, :cond_1

    add-float/2addr v0, v1

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->i:F

    sub-float/2addr v0, p1

    :goto_0
    float-to-int p1, v0

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->k:Landroid/graphics/Path;

    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p2}, Landroid/graphics/Path;->reset()V

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->k:Landroid/graphics/Path;

    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    sub-int/2addr v0, p1

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {p2, v0, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->k:Landroid/graphics/Path;

    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, v1

    invoke-virtual {p2, p1, p0}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method

.method public final setDividerColor(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->m:I

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->l:Landroid/graphics/Paint;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->m:I

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public final setStyle(Loi/a;)V
    .locals 2

    const-string v0, "value"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->n:Loi/a;

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iget v1, p1, Loi/a;->a:I

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    iget v1, p1, Loi/a;->b:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget v1, p1, Loi/a;->c:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    iget v1, p1, Loi/a;->d:I

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget v1, p1, Loi/a;->e:I

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->n:Loi/a;

    return-void
.end method
