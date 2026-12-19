.class Landroidx/picker3/widget/SeslColorSpectrumView;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public final A:I

.field public B:I

.field public C:I

.field public D:Landroidx/picker3/widget/l;

.field public final e:Landroid/content/res/Resources;

.field public h:Landroid/graphics/Paint;

.field public i:Landroid/graphics/Paint;

.field public j:Landroid/graphics/Paint;

.field public k:Landroid/graphics/Paint;

.field public l:Landroid/graphics/Paint;

.field public m:Landroid/graphics/drawable/Drawable;

.field public final n:[I

.field public o:F

.field public p:F

.field public final q:I

.field public final r:Landroid/graphics/Rect;

.field public final s:Landroid/graphics/Rect;

.field public t:Landroidx/picker3/widget/i;

.field public final u:I

.field public final v:I

.field public final w:I

.field public x:F

.field public y:Z

.field public final z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x6

    new-array p2, p2, [I

    fill-array-data p2, :array_0

    iput-object p2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->n:[I

    const/4 p2, 0x0

    iput p2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->u:I

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070914

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070912

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->v:I

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070913

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->w:I

    iput-boolean p2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->y:Z

    const/4 v3, -0x1

    iput v3, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->B:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->e:Landroid/content/res/Resources;

    new-instance v3, Landroidx/picker3/widget/l;

    invoke-direct {v3, p0, p0}, Landroidx/picker3/widget/l;-><init>(Landroidx/picker3/widget/SeslColorSpectrumView;Landroid/view/View;)V

    iput-object v3, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->D:Landroidx/picker3/widget/l;

    invoke-static {p0, v3}, Ly0/y0;->j(Landroid/view/View;Ly0/c;)V

    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Landroid/view/View;->setImportantForAccessibility(I)V

    const v3, 0x7f070774

    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const v4, 0x7f070772

    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    const/high16 v6, 0x41c80000    # 25.0f

    div-float/2addr v4, v6

    float-to-int v4, v4

    iput v4, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->z:I

    const v4, 0x7f07077c

    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    const/high16 v6, 0x41f00000    # 30.0f

    div-float/2addr v4, v6

    float-to-int v4, v4

    iput v4, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->A:I

    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4, v1, v2, v3, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v4, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->r:Landroid/graphics/Rect;

    new-instance v1, Landroid/graphics/Rect;

    const v2, 0x7f070775

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    const v3, 0x7f070773

    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-direct {v1, p2, p2, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->s:Landroid/graphics/Rect;

    const p2, 0x7f0707c4

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->q:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    const p2, 0x7f0707c3

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    const/4 p2, 0x4

    int-to-float p2, p2

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p2, v1

    float-to-int p2, p2

    iput p2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->u:I

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->h:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->i:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->l:Landroid/graphics/Paint;

    iget-object p2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->i:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->i:Landroid/graphics/Paint;

    const v1, 0x7f06044d

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->i:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p2, 0x7f0802e7

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->m:Landroid/graphics/drawable/Drawable;

    iget-object p2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->l:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p0, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->l:Landroid/graphics/Paint;

    const p2, 0x7f060452

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void

    :array_0
    .array-data 4
        -0xff01
        -0xffff01
        -0xff0001
        -0xff0100
        -0x100
        -0x10000
    .end array-data
.end method


# virtual methods
.method public final a(I)V
    .locals 7

    const/4 v0, 0x3

    new-array v0, v0, [F

    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    iget-object v1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->r:Landroid/graphics/Rect;

    if-eqz v1, :cond_4

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    and-int/lit8 p1, p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const-string p1, "%08x"

    invoke-static {p1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x2

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f13030c

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-boolean v5, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->y:Z

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    iput v6, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    iput v6, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iput v6, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    iget p1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->x:F

    iput p1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    goto :goto_0

    :cond_1
    iget p1, v1, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    aget v5, v0, v4

    mul-float/2addr v3, v5

    const/high16 v5, 0x43960000    # 300.0f

    div-float/2addr v3, v5

    add-float/2addr v3, p1

    iput v3, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    iget p1, v1, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    aget v5, v0, v2

    mul-float/2addr v3, v5

    add-float/2addr v3, p1

    iput v3, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    iget p1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    iget v5, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->v:I

    add-int/2addr v3, v5

    int-to-float v3, v3

    cmpl-float p1, p1, v3

    if-lez p1, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result p1

    add-int/2addr p1, v5

    int-to-float p1, p1

    iput p1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    :cond_2
    iget p1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    iget v5, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->w:I

    add-int/2addr v3, v5

    int-to-float v3, v3

    cmpl-float p1, p1, v3

    if-lez p1, :cond_3

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result p1

    add-int/2addr p1, v5

    int-to-float p1, p1

    iput p1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    :cond_3
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "updateCursorPosition() HSV["

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v1, v0, v4

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v3, v0, v2

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v0, v0, v2

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, "] mCursorPosX="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " mCursorPosY="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SeslColorSpectrumView"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final b(I)V
    .locals 3

    const-string v0, "updateCursorColor color "

    const-string v1, "SeslColorSpectrumView"

    invoke-static {v0, p1, v1}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    and-int/lit8 v1, p1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "%08x"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1302c2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "#"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f13030c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iget-object p0, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->h:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    :cond_0
    const/16 v0, 0xff

    invoke-static {p1, v0}, Lr0/a;->j(II)I

    move-result p1

    iget-object p0, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->h:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColor(I)V

    :goto_0
    return-void
.end method

.method public final dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->D:Landroidx/picker3/widget/l;

    invoke-virtual {v0, p1}, Landroidx/customview/widget/b;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/view/View;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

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

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->s:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, v1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget v4, v1, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v1

    iget v10, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->u:I

    int-to-float v6, v10

    int-to-float v7, v10

    iget-object v8, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->l:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    new-instance v1, Landroid/graphics/LinearGradient;

    iget-object v8, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->r:Landroid/graphics/Rect;

    iget v2, v8, Landroid/graphics/Rect;->right:I

    int-to-float v12, v2

    iget v2, v8, Landroid/graphics/Rect;->top:I

    int-to-float v13, v2

    iget v3, v8, Landroid/graphics/Rect;->left:I

    int-to-float v14, v3

    int-to-float v15, v2

    iget-object v2, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->n:[I

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v11, v1

    move-object/from16 v16, v2

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    new-instance v2, Landroid/graphics/Paint;

    const/4 v11, 0x1

    invoke-direct {v2, v11}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->k:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->k:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v1, Landroid/graphics/LinearGradient;

    iget v2, v8, Landroid/graphics/Rect;->left:I

    int-to-float v13, v2

    iget v3, v8, Landroid/graphics/Rect;->top:I

    int-to-float v14, v3

    int-to-float v15, v2

    iget v2, v8, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    const/16 v17, -0x1

    const/16 v18, 0x0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v12, v1

    move/from16 v16, v2

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v11}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->j:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v1, v8, Landroid/graphics/Rect;->left:I

    int-to-float v2, v1

    iget v1, v8, Landroid/graphics/Rect;->top:I

    int-to-float v3, v1

    iget v1, v8, Landroid/graphics/Rect;->right:I

    int-to-float v4, v1

    iget v1, v8, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v1

    int-to-float v6, v10

    int-to-float v7, v10

    iget-object v12, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->k:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move-object v13, v8

    move-object v8, v12

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget v1, v13, Landroid/graphics/Rect;->left:I

    int-to-float v2, v1

    iget v1, v13, Landroid/graphics/Rect;->top:I

    int-to-float v3, v1

    iget v1, v13, Landroid/graphics/Rect;->right:I

    int-to-float v4, v1

    iget v1, v13, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v1

    int-to-float v6, v10

    int-to-float v7, v10

    iget-object v8, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->j:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget v1, v13, Landroid/graphics/Rect;->left:I

    int-to-float v2, v1

    iget v1, v13, Landroid/graphics/Rect;->top:I

    int-to-float v3, v1

    iget v1, v13, Landroid/graphics/Rect;->right:I

    int-to-float v4, v1

    iget v1, v13, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v1

    int-to-float v6, v10

    int-to-float v7, v10

    iget-object v8, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->i:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    iget v2, v13, Landroid/graphics/Rect;->left:I

    int-to-float v3, v2

    cmpg-float v1, v1, v3

    if-gez v1, :cond_0

    int-to-float v1, v2

    iput v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    :cond_0
    iget v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    iget v2, v13, Landroid/graphics/Rect;->top:I

    int-to-float v3, v2

    cmpg-float v1, v1, v3

    if-gez v1, :cond_1

    int-to-float v1, v2

    iput v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    :cond_1
    iget v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    iget v2, v13, Landroid/graphics/Rect;->right:I

    iget v3, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->v:I

    add-int v4, v2, v3

    int-to-float v4, v4

    cmpl-float v1, v1, v4

    if-lez v1, :cond_2

    add-int/2addr v2, v3

    int-to-float v1, v2

    iput v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    :cond_2
    iget v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    iget v2, v13, Landroid/graphics/Rect;->bottom:I

    iget v3, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->w:I

    add-int v4, v2, v3

    int-to-float v4, v4

    cmpl-float v1, v1, v4

    if-lez v1, :cond_3

    add-int/2addr v2, v3

    int-to-float v1, v2

    iput v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    :cond_3
    iget v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    iget v2, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    iget v3, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->q:I

    int-to-float v4, v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    iget-object v5, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->h:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->m:Landroid/graphics/drawable/Drawable;

    iget v2, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    float-to-int v4, v2

    div-int/lit8 v5, v3, 0x2

    sub-int/2addr v4, v5

    iget v5, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    float-to-int v6, v5

    div-int/lit8 v7, v3, 0x2

    sub-int/2addr v6, v7

    float-to-int v2, v2

    div-int/lit8 v7, v3, 0x2

    add-int/2addr v7, v2

    float-to-int v2, v5

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v2

    invoke-virtual {v1, v4, v6, v7, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->m:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v9}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {v0, v11}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->playSoundEffect(I)V

    :cond_2
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput v0, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->x:F

    iget-object v2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->r:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    iget v4, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->v:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    cmpl-float v3, v0, v3

    if-lez v3, :cond_3

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    add-int/2addr v3, v4

    int-to-float v3, v3

    iput v3, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->x:F

    :cond_3
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v3

    iget v5, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->w:I

    add-int/2addr v3, v5

    int-to-float v3, v3

    cmpl-float v3, p1, v3

    if-lez v3, :cond_4

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    :cond_4
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    add-int/2addr v3, v4

    int-to-float v3, v3

    cmpl-float v3, v0, v3

    if-lez v3, :cond_5

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v0

    add-int/2addr v0, v4

    int-to-float v0, v0

    :cond_5
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v3

    add-int/2addr v3, v5

    int-to-float v3, v3

    cmpl-float v3, p1, v3

    if-lez v3, :cond_6

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result p1

    add-int/2addr p1, v5

    int-to-float p1, p1

    :cond_6
    const/4 v3, 0x0

    cmpg-float v4, v0, v3

    if-gez v4, :cond_7

    move v0, v3

    :cond_7
    cmpg-float v4, p1, v3

    if-gez v4, :cond_8

    move p1, v3

    :cond_8
    iput v0, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    iput p1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    iget p1, v2, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    sub-float/2addr v0, p1

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v0, p1

    const/high16 p1, 0x43960000    # 300.0f

    mul-float/2addr v0, p1

    iget p1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    iget v4, v2, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    sub-float/2addr p1, v4

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr p1, v2

    cmpg-float v2, v0, v3

    if-gez v2, :cond_9

    goto :goto_1

    :cond_9
    move v3, v0

    :goto_1
    iget-object v0, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->t:Landroidx/picker3/widget/i;

    if-eqz v0, :cond_a

    invoke-virtual {v0, v3, p1}, Landroidx/picker3/widget/i;->b(FF)V

    goto :goto_2

    :cond_a
    const-string p1, "SeslColorSpectrumView"

    const-string v0, "Listener is not set."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    iget p1, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->o:F

    iget v0, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->A:I

    int-to-float v0, v0

    div-float/2addr p1, v0

    float-to-int p1, p1

    iget v0, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->p:F

    iget v2, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->z:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    float-to-int v0, v0

    mul-int/lit8 v0, v0, 0x1e

    add-int/2addr v0, p1

    iput v0, p0, Landroidx/picker3/widget/SeslColorSpectrumView;->B:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return v1
.end method
