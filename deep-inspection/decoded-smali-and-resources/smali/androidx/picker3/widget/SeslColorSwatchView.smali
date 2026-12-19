.class Landroidx/picker3/widget/SeslColorSwatchView;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public A:I

.field public final B:[[I

.field public final C:[[I

.field public D:[F

.field public final E:[[Ljava/lang/StringBuilder;

.field public final e:I

.field public h:Landroidx/picker3/widget/i;

.field public i:Landroid/graphics/drawable/GradientDrawable;

.field public j:Landroid/graphics/Rect;

.field public k:Landroid/graphics/Rect;

.field public final l:Landroid/content/res/Resources;

.field public final m:F

.field public final n:F

.field public final o:Landroid/graphics/Point;

.field public p:I

.field public final q:I

.field public final r:I

.field public s:Z

.field public t:Z

.field public final u:Landroid/graphics/Paint;

.field public final v:Landroid/graphics/Paint;

.field public w:Landroid/graphics/Paint;

.field public final x:Landroid/graphics/RectF;

.field public final y:Landroid/graphics/RectF;

.field public z:Landroidx/picker3/widget/m;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 17

    move-object/from16 v0, p0

    const/4 v1, 0x0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-direct {v0, v2, v3, v1, v1}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    iput v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->e:I

    const/4 v3, -0x1

    iput v3, v0, Landroidx/picker3/widget/SeslColorSwatchView;->p:I

    iput-boolean v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->s:Z

    const/4 v4, 0x1

    iput-boolean v4, v0, Landroidx/picker3/widget/SeslColorSwatchView;->t:Z

    const/16 v5, 0xb

    new-array v6, v5, [[I

    const/16 v7, 0xa

    new-array v8, v7, [I

    fill-array-data v8, :array_0

    aput-object v8, v6, v1

    new-array v8, v7, [I

    fill-array-data v8, :array_1

    aput-object v8, v6, v4

    new-array v8, v7, [I

    fill-array-data v8, :array_2

    const/4 v9, 0x2

    aput-object v8, v6, v9

    new-array v8, v7, [I

    fill-array-data v8, :array_3

    const/4 v10, 0x3

    aput-object v8, v6, v10

    new-array v8, v7, [I

    fill-array-data v8, :array_4

    const/4 v11, 0x4

    aput-object v8, v6, v11

    new-array v8, v7, [I

    fill-array-data v8, :array_5

    const/4 v12, 0x5

    aput-object v8, v6, v12

    new-array v8, v7, [I

    fill-array-data v8, :array_6

    const/4 v13, 0x6

    aput-object v8, v6, v13

    new-array v8, v7, [I

    fill-array-data v8, :array_7

    const/4 v14, 0x7

    aput-object v8, v6, v14

    new-array v8, v7, [I

    fill-array-data v8, :array_8

    const/16 v15, 0x8

    aput-object v8, v6, v15

    new-array v8, v7, [I

    fill-array-data v8, :array_9

    const/16 v16, 0x9

    aput-object v8, v6, v16

    new-array v8, v7, [I

    fill-array-data v8, :array_a

    aput-object v8, v6, v7

    iput-object v6, v0, Landroidx/picker3/widget/SeslColorSwatchView;->B:[[I

    new-array v5, v5, [[I

    new-array v6, v7, [I

    fill-array-data v6, :array_b

    aput-object v6, v5, v1

    new-array v1, v7, [I

    fill-array-data v1, :array_c

    aput-object v1, v5, v4

    new-array v1, v7, [I

    fill-array-data v1, :array_d

    aput-object v1, v5, v9

    new-array v1, v7, [I

    fill-array-data v1, :array_e

    aput-object v1, v5, v10

    new-array v1, v7, [I

    fill-array-data v1, :array_f

    aput-object v1, v5, v11

    new-array v1, v7, [I

    fill-array-data v1, :array_10

    aput-object v1, v5, v12

    new-array v1, v7, [I

    fill-array-data v1, :array_11

    aput-object v1, v5, v13

    new-array v1, v7, [I

    fill-array-data v1, :array_12

    aput-object v1, v5, v14

    new-array v1, v7, [I

    fill-array-data v1, :array_13

    aput-object v1, v5, v15

    new-array v1, v7, [I

    fill-array-data v1, :array_14

    aput-object v1, v5, v16

    new-array v1, v7, [I

    fill-array-data v1, :array_15

    aput-object v1, v5, v7

    iput-object v5, v0, Landroidx/picker3/widget/SeslColorSwatchView;->C:[[I

    new-array v1, v9, [I

    fill-array-data v1, :array_16

    const-class v5, Ljava/lang/StringBuilder;

    invoke-static {v5, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[Ljava/lang/StringBuilder;

    iput-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->E:[[Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iput-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->l:Landroid/content/res/Resources;

    const v2, 0x7f0802f4

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/GradientDrawable;

    iput-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->i:Landroid/graphics/drawable/GradientDrawable;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->j:Landroid/graphics/Rect;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->k:Landroid/graphics/Rect;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->w:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->w:Landroid/graphics/Paint;

    const v5, 0x7f06044a

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->w:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/BlurMaskFilter;

    sget-object v6, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {v5, v7, v6}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    new-instance v2, Landroidx/picker3/widget/m;

    invoke-direct {v2, v0, v0}, Landroidx/picker3/widget/m;-><init>(Landroidx/picker3/widget/SeslColorSwatchView;Landroid/view/View;)V

    iput-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->z:Landroidx/picker3/widget/m;

    invoke-static {v0, v2}, Ly0/y0;->j(Landroid/view/View;Ly0/c;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setImportantForAccessibility(I)V

    const v2, 0x7f070777

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    div-float/2addr v4, v7

    iput v4, v0, Landroidx/picker3/widget/SeslColorSwatchView;->m:F

    const v4, 0x7f07077c

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    const/high16 v6, 0x41300000    # 11.0f

    div-float/2addr v5, v6

    iput v5, v0, Landroidx/picker3/widget/SeslColorSwatchView;->n:F

    const v5, 0x7f070927

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    iput v5, v0, Landroidx/picker3/widget/SeslColorSwatchView;->q:I

    const v6, 0x7f070928

    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    iput v6, v0, Landroidx/picker3/widget/SeslColorSwatchView;->r:I

    new-instance v7, Landroid/graphics/RectF;

    int-to-float v8, v5

    const/high16 v9, 0x40900000    # 4.5f

    add-float/2addr v8, v9

    int-to-float v10, v6

    add-float/2addr v10, v9

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    add-int/2addr v4, v5

    int-to-float v4, v4

    add-float/2addr v4, v9

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    add-int/2addr v2, v6

    int-to-float v2, v2

    add-float/2addr v2, v9

    invoke-direct {v7, v8, v10, v4, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v7, v0, Landroidx/picker3/widget/SeslColorSwatchView;->x:Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/RectF;

    const v4, 0x7f07077d

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    int-to-float v4, v4

    const v5, 0x7f070778

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    int-to-float v5, v5

    const/4 v6, 0x0

    invoke-direct {v2, v6, v6, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->y:Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v3, v3}, Landroid/graphics/Point;-><init>(II)V

    iput-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->o:Landroid/graphics/Point;

    int-to-float v2, v11

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->e:I

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->u:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v3, 0x7f06044e

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x3e800000    # 0.25f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->v:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, 0x7f060452

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void

    :array_0
    .array-data 4
        -0x1
        -0x333334
        -0x4c4c4d
        -0x666667
        -0x7d7d7e
        -0x99999a
        -0xb2b2b3
        -0xcccccd
        -0xe5e5e6
        -0x1000000
    .end array-data

    :array_1
    .array-data 4
        -0x5758
        -0x9495
        -0xc2c3
        -0xebec
        -0x10000
        -0x60000
        -0x250000
        -0x580000
        -0xa40000
        -0xcd0000
    .end array-data

    :array_2
    .array-data 4
        -0x2b58
        -0x4a95
        -0x63c8
        -0x77f1
        -0x8000
        -0x58300
        -0x249200
        -0x57ac00
        -0xa3d200
        -0xcce600
    .end array-data

    :array_3
    .array-data 4
        -0x58
        -0x9a
        -0xc8
        -0x100
        -0x50400
        -0x50600
        -0x242500
        -0x5c5d00
        -0xa3a400
        -0xcccd00
    .end array-data

    :array_4
    .array-data 4
        -0x570058
        -0x99009a
        -0xc700c8
        -0xf500f6
        -0xff0100
        -0xff0600
        -0xff2500
        -0xff5d00
        -0xffa400
        -0xffcd00
    .end array-data

    :array_5
    .array-data 4
        -0x570035
        -0x99005d
        -0xc70078
        -0xf00091
        -0xff009a
        -0xff0a9e
        -0xff24a8
        -0xff5cbf
        -0xffa3db
        -0xffccec
    .end array-data

    :array_6
    .array-data 4
        -0x570001
        -0x990001
        -0xc20001
        -0xf50001
        -0xff0001
        -0xff0a0b
        -0xff2425
        -0xff5c5d
        -0xffa3a4
        -0xffcccd
    .end array-data

    :array_7
    .array-data 4
        -0x572b01
        -0x944a01
        -0xc76301
        -0xeb7501
        -0xff7f01
        -0xff8206
        -0xff9125
        -0xffab58
        -0xffce9f
        -0xffe5cd
    .end array-data

    :array_8
    .array-data 4
        -0x575701
        -0x949401
        -0xc7c701
        -0xf5f501
        -0xffff01
        -0xffff06
        -0xffff25
        -0xffff58
        -0xffff9f
        -0xffffcd
    .end array-data

    :array_9
    .array-data 4
        -0x345701
        -0x599401
        -0x77c701
        -0x90f001
        -0x99ff01
        -0x9bff06
        -0xa7ff25
        -0xbcff58
        -0xdaffa4
        -0xebffcd
    .end array-data

    :array_a
    .array-data 4
        -0x5701
        -0x9901
        -0xc701
        -0xf001
        -0xff01
        -0x5ff06
        -0x24ff25
        -0x57ff58
        -0x9eff9f
        -0xccffcd
    .end array-data

    :array_b
    .array-data 4
        0x64
        0x50
        0x46
        0x3c
        0x33
        0x28
        0x1e
        0x14
        0xa
        0x0
    .end array-data

    :array_c
    .array-data 4
        0x53
        0x47
        0x3e
        0x36
        0x32
        0x31
        0x2b
        0x21
        0x12
        0xa
    .end array-data

    :array_d
    .array-data 4
        0x53
        0x47
        0x3d
        0x35
        0x32
        0x31
        0x2b
        0x21
        0x12
        0xa
    .end array-data

    :array_e
    .array-data 4
        0x53
        0x46
        0x3d
        0x32
        0x33
        0x31
        0x2b
        0x20
        0x12
        0xa
    .end array-data

    :array_f
    .array-data 4
        0x53
        0x46
        0x3d
        0x34
        0x32
        0x31
        0x2b
        0x20
        0x12
        0xa
    .end array-data

    :array_10
    .array-data 4
        0x53
        0x46
        0x3d
        0x35
        0x32
        0x30
        0x2b
        0x20
        0x12
        0xa
    .end array-data

    :array_11
    .array-data 4
        0x53
        0x46
        0x3e
        0x34
        0x32
        0x30
        0x2b
        0x20
        0x12
        0xa
    .end array-data

    :array_12
    .array-data 4
        0x53
        0x47
        0x3d
        0x36
        0x32
        0x31
        0x2b
        0x21
        0x13
        0xa
    .end array-data

    :array_13
    .array-data 4
        0x53
        0x47
        0x3d
        0x34
        0x32
        0x31
        0x2b
        0x21
        0x13
        0xa
    .end array-data

    :array_14
    .array-data 4
        0x53
        0x47
        0x3d
        0x35
        0x32
        0x31
        0x2b
        0x21
        0x12
        0xa
    .end array-data

    :array_15
    .array-data 4
        0x53
        0x46
        0x3d
        0x35
        0x32
        0x31
        0x2b
        0x21
        0x13
        0xa
    .end array-data

    :array_16
    .array-data 4
        0xb
        0xa
    .end array-data
.end method


# virtual methods
.method public final a(I)Ljava/lang/StringBuilder;
    .locals 2

    invoke-virtual {p0, p1}, Landroidx/picker3/widget/SeslColorSwatchView;->b(I)Landroid/graphics/Point;

    move-result-object p1

    iget-boolean v0, p0, Landroidx/picker3/widget/SeslColorSwatchView;->s:Z

    if-eqz v0, :cond_1

    iget v0, p1, Landroid/graphics/Point;->x:I

    iget-object v1, p0, Landroidx/picker3/widget/SeslColorSwatchView;->E:[[Ljava/lang/StringBuilder;

    aget-object v1, v1, v0

    iget p1, p1, Landroid/graphics/Point;->y:I

    aget-object v1, v1, p1

    if-nez v1, :cond_0

    iget-object p0, p0, Landroidx/picker3/widget/SeslColorSwatchView;->z:Landroidx/picker3/widget/m;

    mul-int/lit8 p1, p1, 0xb

    add-int/2addr p1, v0

    sget v0, Landroidx/picker3/widget/m;->l:I

    invoke-virtual {p0, p1}, Landroidx/picker3/widget/m;->d(I)Ljava/lang/StringBuilder;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public final b(I)Landroid/graphics/Point;
    .locals 7

    shr-int/lit8 v0, p1, 0x10

    const/16 v1, 0xff

    and-int/2addr v0, v1

    shr-int/lit8 v2, p1, 0x8

    and-int/2addr v2, v1

    and-int/2addr p1, v1

    invoke-static {v1, v0, v2, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    new-instance v0, Landroid/graphics/Point;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    const/4 v2, 0x0

    iput-boolean v2, p0, Landroidx/picker3/widget/SeslColorSwatchView;->s:Z

    move v3, v2

    :goto_0
    const/16 v4, 0xb

    const/4 v5, 0x1

    if-ge v3, v4, :cond_2

    move v4, v2

    :goto_1
    const/16 v6, 0xa

    if-ge v4, v6, :cond_1

    iget-object v6, p0, Landroidx/picker3/widget/SeslColorSwatchView;->B:[[I

    aget-object v6, v6, v3

    aget v6, v6, v4

    if-ne v6, p1, :cond_0

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Point;->set(II)V

    iput-boolean v5, p0, Landroidx/picker3/widget/SeslColorSwatchView;->s:Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    iput-boolean v5, p0, Landroidx/picker3/widget/SeslColorSwatchView;->t:Z

    iget-boolean p1, p0, Landroidx/picker3/widget/SeslColorSwatchView;->s:Z

    if-nez p1, :cond_3

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorSwatchView;->o:Landroid/graphics/Point;

    invoke-virtual {p1, v1, v1}, Landroid/graphics/Point;->equals(II)Z

    move-result p1

    if-nez p1, :cond_3

    iput-boolean v2, p0, Landroidx/picker3/widget/SeslColorSwatchView;->t:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_3
    return-object v0
.end method

.method public final c(Landroid/graphics/Rect;)V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->o:Landroid/graphics/Point;

    iget v2, v1, Landroid/graphics/Point;->x:I

    int-to-double v3, v2

    const-wide v5, 0x3fa999999999999aL    # 0.05

    sub-double/2addr v3, v5

    iget v7, v0, Landroidx/picker3/widget/SeslColorSwatchView;->n:F

    float-to-double v8, v7

    mul-double/2addr v3, v8

    const-wide/high16 v8, 0x4012000000000000L    # 4.5

    add-double/2addr v3, v8

    iget v10, v0, Landroidx/picker3/widget/SeslColorSwatchView;->q:I

    int-to-double v11, v10

    add-double/2addr v3, v11

    double-to-int v3, v3

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-double v11, v1

    sub-double/2addr v11, v5

    iget v4, v0, Landroidx/picker3/widget/SeslColorSwatchView;->m:F

    float-to-double v13, v4

    mul-double/2addr v11, v13

    add-double/2addr v11, v8

    iget v0, v0, Landroidx/picker3/widget/SeslColorSwatchView;->r:I

    int-to-double v13, v0

    add-double/2addr v11, v13

    double-to-int v11, v11

    add-int/lit8 v2, v2, 0x1

    int-to-double v12, v2

    add-double/2addr v12, v5

    float-to-double v14, v7

    mul-double/2addr v12, v14

    add-double/2addr v12, v8

    int-to-double v14, v10

    add-double/2addr v12, v14

    double-to-int v2, v12

    add-int/lit8 v1, v1, 0x1

    int-to-double v12, v1

    add-double/2addr v12, v5

    float-to-double v4, v4

    mul-double/2addr v12, v4

    add-double/2addr v12, v8

    int-to-double v0, v0

    add-double/2addr v12, v0

    double-to-int v0, v12

    move-object/from16 v1, p1

    invoke-virtual {v1, v3, v11, v2, v0}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method public final d(Landroid/graphics/Rect;)V
    .locals 12

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorSwatchView;->o:Landroid/graphics/Point;

    iget v1, v0, Landroid/graphics/Point;->x:I

    int-to-float v2, v1

    iget v3, p0, Landroidx/picker3/widget/SeslColorSwatchView;->n:F

    mul-float/2addr v2, v3

    const/high16 v4, 0x40900000    # 4.5f

    add-float/2addr v2, v4

    iget v5, p0, Landroidx/picker3/widget/SeslColorSwatchView;->q:I

    int-to-float v6, v5

    add-float/2addr v2, v6

    float-to-int v2, v2

    iget v0, v0, Landroid/graphics/Point;->y:I

    int-to-float v6, v0

    iget v7, p0, Landroidx/picker3/widget/SeslColorSwatchView;->m:F

    mul-float/2addr v6, v7

    add-float/2addr v6, v4

    iget p0, p0, Landroidx/picker3/widget/SeslColorSwatchView;->r:I

    int-to-float v4, p0

    add-float/2addr v6, v4

    float-to-int v4, v6

    add-int/lit8 v1, v1, 0x1

    int-to-double v8, v1

    const-wide v10, 0x3fa999999999999aL    # 0.05

    add-double/2addr v8, v10

    float-to-double v10, v3

    mul-double/2addr v8, v10

    const-wide/high16 v10, 0x4012000000000000L    # 4.5

    add-double/2addr v8, v10

    int-to-double v5, v5

    add-double/2addr v8, v5

    double-to-int v1, v8

    add-int/lit8 v0, v0, 0x1

    int-to-double v5, v0

    const-wide v8, 0x3fb999999999999aL    # 0.1

    add-double/2addr v5, v8

    float-to-double v7, v7

    mul-double/2addr v5, v7

    add-double/2addr v5, v10

    int-to-double v7, p0

    add-double/2addr v5, v7

    double-to-int p0, v5

    invoke-virtual {p1, v2, v4, v1, p0}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method public final dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorSwatchView;->z:Landroidx/picker3/widget/m;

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
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8}, Landroid/graphics/Paint;-><init>()V

    iget-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->y:Landroid/graphics/RectF;

    iget v9, v0, Landroidx/picker3/widget/SeslColorSwatchView;->e:I

    int-to-float v2, v9

    int-to-float v3, v9

    iget-object v4, v0, Landroidx/picker3/widget/SeslColorSwatchView;->v:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v10, 0x0

    move v11, v10

    :goto_0
    const/16 v1, 0xb

    const/16 v2, 0x8

    if-ge v11, v1, :cond_6

    move v12, v10

    :goto_1
    const/16 v1, 0xa

    if-ge v12, v1, :cond_5

    iget-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->B:[[I

    aget-object v1, v1, v11

    aget v1, v1, v12

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v3, 0x3

    const/4 v4, 0x2

    iget v5, v0, Landroidx/picker3/widget/SeslColorSwatchView;->m:F

    iget v6, v0, Landroidx/picker3/widget/SeslColorSwatchView;->r:I

    iget v13, v0, Landroidx/picker3/widget/SeslColorSwatchView;->n:F

    iget v14, v0, Landroidx/picker3/widget/SeslColorSwatchView;->q:I

    const/4 v15, 0x1

    const/16 v16, 0x0

    if-nez v11, :cond_0

    if-nez v12, :cond_0

    new-array v2, v2, [F

    int-to-float v1, v9

    aput v1, v2, v10

    int-to-float v1, v9

    aput v1, v2, v15

    aput v16, v2, v4

    aput v16, v2, v3

    const/4 v1, 0x4

    aput v16, v2, v1

    const/4 v1, 0x5

    aput v16, v2, v1

    const/4 v1, 0x6

    aput v16, v2, v1

    const/4 v1, 0x7

    aput v16, v2, v1

    iput-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->D:[F

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    int-to-float v2, v14

    int-to-float v3, v11

    const/high16 v4, 0x40900000    # 4.5f

    invoke-static {v3, v13, v2, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v2

    float-to-int v2, v2

    int-to-float v2, v2

    int-to-float v3, v6

    int-to-float v15, v12

    invoke-static {v15, v5, v3, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v3

    float-to-int v3, v3

    int-to-float v3, v3

    int-to-float v14, v14

    add-int/lit8 v15, v11, 0x1

    int-to-float v15, v15

    invoke-static {v13, v15, v14, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v13

    float-to-int v13, v13

    int-to-float v13, v13

    int-to-float v6, v6

    add-int/lit8 v14, v12, 0x1

    int-to-float v14, v14

    invoke-static {v5, v14, v6, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v4

    float-to-int v4, v4

    int-to-float v4, v4

    iget-object v5, v0, Landroidx/picker3/widget/SeslColorSwatchView;->D:[F

    sget-object v23, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object/from16 v17, v1

    move/from16 v18, v2

    move/from16 v19, v3

    move/from16 v20, v13

    move/from16 v21, v4

    move-object/from16 v22, v5

    invoke-virtual/range {v17 .. v23}, Landroid/graphics/Path;->addRoundRect(FFFF[FLandroid/graphics/Path$Direction;)V

    invoke-virtual {v7, v1, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_2

    :cond_0
    if-nez v11, :cond_1

    const/16 v1, 0x9

    if-ne v12, v1, :cond_1

    const/16 v1, 0x8

    new-array v1, v1, [F

    aput v16, v1, v10

    aput v16, v1, v15

    aput v16, v1, v4

    aput v16, v1, v3

    const/4 v2, 0x4

    aput v16, v1, v2

    const/4 v2, 0x5

    aput v16, v1, v2

    int-to-float v2, v9

    const/4 v3, 0x6

    aput v2, v1, v3

    int-to-float v2, v9

    const/4 v3, 0x7

    aput v2, v1, v3

    iput-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->D:[F

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    int-to-float v2, v14

    int-to-float v3, v11

    const/high16 v4, 0x40900000    # 4.5f

    invoke-static {v3, v13, v2, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v2

    float-to-int v2, v2

    int-to-float v2, v2

    int-to-float v3, v6

    int-to-float v15, v12

    invoke-static {v15, v5, v3, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v3

    float-to-int v3, v3

    int-to-float v3, v3

    int-to-float v14, v14

    add-int/lit8 v15, v11, 0x1

    int-to-float v15, v15

    invoke-static {v13, v15, v14, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v13

    float-to-int v13, v13

    int-to-float v13, v13

    int-to-float v6, v6

    add-int/lit8 v14, v12, 0x1

    int-to-float v14, v14

    invoke-static {v5, v14, v6, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v4

    float-to-int v4, v4

    int-to-float v4, v4

    iget-object v5, v0, Landroidx/picker3/widget/SeslColorSwatchView;->D:[F

    sget-object v23, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object/from16 v17, v1

    move/from16 v18, v2

    move/from16 v19, v3

    move/from16 v20, v13

    move/from16 v21, v4

    move-object/from16 v22, v5

    invoke-virtual/range {v17 .. v23}, Landroid/graphics/Path;->addRoundRect(FFFF[FLandroid/graphics/Path$Direction;)V

    invoke-virtual {v7, v1, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_2

    :cond_1
    const/16 v1, 0xa

    if-ne v11, v1, :cond_3

    if-nez v12, :cond_2

    const/16 v1, 0x8

    new-array v1, v1, [F

    aput v16, v1, v10

    aput v16, v1, v15

    int-to-float v2, v9

    aput v2, v1, v4

    int-to-float v2, v9

    aput v2, v1, v3

    const/4 v2, 0x4

    aput v16, v1, v2

    const/4 v2, 0x5

    aput v16, v1, v2

    const/4 v2, 0x6

    aput v16, v1, v2

    const/4 v2, 0x7

    aput v16, v1, v2

    iput-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->D:[F

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    int-to-float v2, v14

    int-to-float v3, v11

    const/high16 v4, 0x40900000    # 4.5f

    invoke-static {v3, v13, v2, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v2

    float-to-int v2, v2

    int-to-float v2, v2

    int-to-float v3, v6

    int-to-float v15, v12

    invoke-static {v15, v5, v3, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v3

    float-to-int v3, v3

    int-to-float v3, v3

    int-to-float v14, v14

    add-int/lit8 v15, v11, 0x1

    int-to-float v15, v15

    invoke-static {v13, v15, v14, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v13

    float-to-int v13, v13

    int-to-float v13, v13

    int-to-float v6, v6

    add-int/lit8 v14, v12, 0x1

    int-to-float v14, v14

    invoke-static {v5, v14, v6, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v4

    float-to-int v4, v4

    int-to-float v4, v4

    iget-object v5, v0, Landroidx/picker3/widget/SeslColorSwatchView;->D:[F

    sget-object v23, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object/from16 v17, v1

    move/from16 v18, v2

    move/from16 v19, v3

    move/from16 v20, v13

    move/from16 v21, v4

    move-object/from16 v22, v5

    invoke-virtual/range {v17 .. v23}, Landroid/graphics/Path;->addRoundRect(FFFF[FLandroid/graphics/Path$Direction;)V

    invoke-virtual {v7, v1, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_2

    :cond_2
    const/16 v1, 0xa

    :cond_3
    if-ne v11, v1, :cond_4

    const/16 v1, 0x9

    if-ne v12, v1, :cond_4

    const/16 v1, 0x8

    new-array v1, v1, [F

    aput v16, v1, v10

    aput v16, v1, v15

    aput v16, v1, v4

    aput v16, v1, v3

    int-to-float v2, v9

    const/4 v3, 0x4

    aput v2, v1, v3

    int-to-float v2, v9

    const/4 v3, 0x5

    aput v2, v1, v3

    const/4 v2, 0x6

    aput v16, v1, v2

    const/4 v2, 0x7

    aput v16, v1, v2

    iput-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->D:[F

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    int-to-float v2, v14

    int-to-float v3, v11

    const/high16 v4, 0x40900000    # 4.5f

    invoke-static {v3, v13, v2, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v2

    float-to-int v2, v2

    int-to-float v2, v2

    int-to-float v3, v6

    int-to-float v15, v12

    invoke-static {v15, v5, v3, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v3

    float-to-int v3, v3

    int-to-float v3, v3

    int-to-float v14, v14

    add-int/lit8 v15, v11, 0x1

    int-to-float v15, v15

    invoke-static {v13, v15, v14, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v13

    float-to-int v13, v13

    int-to-float v13, v13

    int-to-float v6, v6

    add-int/lit8 v14, v12, 0x1

    int-to-float v14, v14

    invoke-static {v5, v14, v6, v4}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v4

    float-to-int v4, v4

    int-to-float v4, v4

    iget-object v5, v0, Landroidx/picker3/widget/SeslColorSwatchView;->D:[F

    sget-object v23, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object/from16 v17, v1

    move/from16 v18, v2

    move/from16 v19, v3

    move/from16 v20, v13

    move/from16 v21, v4

    move-object/from16 v22, v5

    invoke-virtual/range {v17 .. v23}, Landroid/graphics/Path;->addRoundRect(FFFF[FLandroid/graphics/Path$Direction;)V

    invoke-virtual {v7, v1, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_2

    :cond_4
    int-to-float v1, v14

    int-to-float v2, v11

    const/high16 v3, 0x40900000    # 4.5f

    invoke-static {v2, v13, v1, v3}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v1

    float-to-int v1, v1

    int-to-float v2, v1

    int-to-float v1, v6

    int-to-float v4, v12

    invoke-static {v4, v5, v1, v3}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v1

    float-to-int v1, v1

    int-to-float v4, v1

    int-to-float v1, v14

    add-int/lit8 v14, v11, 0x1

    int-to-float v14, v14

    invoke-static {v13, v14, v1, v3}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v1

    float-to-int v1, v1

    int-to-float v13, v1

    int-to-float v1, v6

    add-int/lit8 v6, v12, 0x1

    int-to-float v6, v6

    invoke-static {v5, v6, v1, v3}, Landroid/support/v4/media/e;->f(FFFF)F

    move-result v1

    float-to-int v1, v1

    int-to-float v5, v1

    move-object/from16 v1, p1

    move v3, v4

    move v4, v13

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :goto_2
    add-int/lit8 v12, v12, 0x1

    const/16 v2, 0x8

    goto/16 :goto_1

    :cond_5
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_0

    :cond_6
    iget-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->x:Landroid/graphics/RectF;

    int-to-float v2, v9

    int-to-float v3, v9

    iget-object v4, v0, Landroidx/picker3/widget/SeslColorSwatchView;->u:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-boolean v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->t:Z

    if-eqz v1, :cond_9

    iget-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->k:Landroid/graphics/Rect;

    iget-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->w:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    iget-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->o:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->l:Landroid/content/res/Resources;

    const/16 v3, 0x8

    if-eq v1, v3, :cond_8

    const/16 v3, 0x9

    if-ne v1, v3, :cond_7

    goto :goto_3

    :cond_7
    const v1, 0x7f0802f5

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    iput-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->i:Landroid/graphics/drawable/GradientDrawable;

    goto :goto_4

    :cond_8
    :goto_3
    const v1, 0x7f0802f4

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    iput-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->i:Landroid/graphics/drawable/GradientDrawable;

    :goto_4
    iget-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->i:Landroid/graphics/drawable/GradientDrawable;

    iget v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->A:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget-object v1, v0, Landroidx/picker3/widget/SeslColorSwatchView;->i:Landroid/graphics/drawable/GradientDrawable;

    iget-object v2, v0, Landroidx/picker3/widget/SeslColorSwatchView;->j:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    iget-object v0, v0, Landroidx/picker3/widget/SeslColorSwatchView;->i:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v7}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    :cond_9
    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Landroidx/picker3/widget/SeslColorSwatchView;->q:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v1, p0, Landroidx/picker3/widget/SeslColorSwatchView;->r:I

    int-to-float v1, v1

    sub-float/2addr p1, v1

    const/high16 v1, 0x41300000    # 11.0f

    iget v3, p0, Landroidx/picker3/widget/SeslColorSwatchView;->n:F

    mul-float/2addr v1, v3

    const/high16 v4, 0x41200000    # 10.0f

    iget v5, p0, Landroidx/picker3/widget/SeslColorSwatchView;->m:F

    mul-float/2addr v4, v5

    cmpl-float v6, v0, v1

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    if-ltz v6, :cond_1

    sub-float v0, v1, v7

    goto :goto_0

    :cond_1
    cmpg-float v1, v0, v8

    if-gez v1, :cond_2

    move v0, v8

    :cond_2
    :goto_0
    cmpl-float v1, p1, v4

    if-ltz v1, :cond_3

    sub-float p1, v4, v7

    goto :goto_1

    :cond_3
    cmpg-float v1, p1, v8

    if-gez v1, :cond_4

    move p1, v8

    :cond_4
    :goto_1
    new-instance v1, Landroid/graphics/Point;

    iget-object v4, p0, Landroidx/picker3/widget/SeslColorSwatchView;->o:Landroid/graphics/Point;

    iget v6, v4, Landroid/graphics/Point;->x:I

    iget v7, v4, Landroid/graphics/Point;->y:I

    invoke-direct {v1, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    div-float/2addr v0, v3

    float-to-int v0, v0

    div-float/2addr p1, v5

    float-to-int p1, p1

    invoke-virtual {v4, v0, p1}, Landroid/graphics/Point;->set(II)V

    invoke-virtual {v1, v4}, Landroid/graphics/Point;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v2

    if-nez p1, :cond_5

    iget-boolean p1, p0, Landroidx/picker3/widget/SeslColorSwatchView;->t:Z

    if-nez p1, :cond_6

    :cond_5
    iget p1, v4, Landroid/graphics/Point;->x:I

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorSwatchView;->B:[[I

    aget-object p1, v0, p1

    iget v1, v4, Landroid/graphics/Point;->y:I

    aget p1, p1, v1

    iput p1, p0, Landroidx/picker3/widget/SeslColorSwatchView;->A:I

    const/16 v1, 0xff

    invoke-static {p1, v1}, Lr0/a;->j(II)I

    move-result p1

    iput p1, p0, Landroidx/picker3/widget/SeslColorSwatchView;->A:I

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorSwatchView;->k:Landroid/graphics/Rect;

    invoke-virtual {p0, p1}, Landroidx/picker3/widget/SeslColorSwatchView;->d(Landroid/graphics/Rect;)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorSwatchView;->j:Landroid/graphics/Rect;

    invoke-virtual {p0, p1}, Landroidx/picker3/widget/SeslColorSwatchView;->c(Landroid/graphics/Rect;)V

    iget p1, v4, Landroid/graphics/Point;->y:I

    mul-int/lit8 p1, p1, 0xb

    iget v1, v4, Landroid/graphics/Point;->x:I

    add-int/2addr p1, v1

    iput p1, p0, Landroidx/picker3/widget/SeslColorSwatchView;->p:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    iget-object p0, p0, Landroidx/picker3/widget/SeslColorSwatchView;->h:Landroidx/picker3/widget/i;

    if-eqz p0, :cond_6

    iget p1, v4, Landroid/graphics/Point;->x:I

    aget-object p1, v0, p1

    iget v0, v4, Landroid/graphics/Point;->y:I

    aget p1, p1, v0

    invoke-virtual {p0, p1}, Landroidx/picker3/widget/i;->a(I)V

    :cond_6
    return v2
.end method
