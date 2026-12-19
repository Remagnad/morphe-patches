.class public final Lcom/honeyspace/transition/floating/IconShape$Squircle;
.super Lcom/honeyspace/transition/floating/IconShape$PathShape;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/floating/IconShape;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Squircle"
.end annotation


# instance fields
.field private final radiusRatio:F


# direct methods
.method public constructor <init>(F)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/IconShape$PathShape;-><init>()V

    iput p1, p0, Lcom/honeyspace/transition/floating/IconShape$Squircle;->radiusRatio:F

    return-void
.end method

.method private final addLeftCurve(FFFFLandroid/graphics/Path;)V
    .locals 7

    sub-float v1, p1, p4

    sub-float v2, p2, p3

    sub-float v5, p1, p3

    sub-float v4, p2, p4

    move-object v0, p5

    move v3, v5

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    return-void
.end method

.method private final addRightCurve(FFFFLandroid/graphics/Path;)V
    .locals 7

    sub-float v1, p1, p3

    add-float v2, p2, p4

    sub-float v3, p1, p4

    add-float v6, p2, p3

    move-object v0, p5

    move v4, v6

    move v5, p1

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    return-void
.end method

.method public static synthetic b(FFFFFFFFFFFFLandroid/graphics/Path;Lcom/honeyspace/transition/floating/IconShape$Squircle;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static/range {p0 .. p14}, Lcom/honeyspace/transition/floating/IconShape$Squircle;->newUpdateListener$lambda$0(FFFFFFFFFFFFLandroid/graphics/Path;Lcom/honeyspace/transition/floating/IconShape$Squircle;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method private static final newUpdateListener$lambda$0(FFFFFFFFFFFFLandroid/graphics/Path;Lcom/honeyspace/transition/floating/IconShape$Squircle;Landroid/animation/ValueAnimator;)V
    .locals 12

    move-object/from16 v0, p12

    const-string v1, "$outPath"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "this$0"

    move-object/from16 v2, p13

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "anim"

    move-object/from16 v3, p14

    invoke-static {v3, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p14 .. p14}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v1

    const-string v3, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {v1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/4 v3, 0x1

    int-to-float v3, v3

    sub-float/2addr v3, v1

    mul-float v4, v3, p0

    mul-float v5, v1, p1

    add-float/2addr v5, v4

    mul-float v4, v3, p2

    mul-float v6, v1, p3

    add-float/2addr v6, v4

    mul-float v4, v3, p4

    mul-float v7, v1, p5

    add-float/2addr v7, v4

    mul-float v4, v3, p6

    mul-float v8, v1, p7

    add-float/2addr v8, v4

    mul-float v4, v3, p8

    mul-float v9, v1, p9

    add-float/2addr v9, v4

    mul-float v3, v3, p10

    mul-float v1, v1, p11

    add-float/2addr v1, v3

    sub-float v3, v6, v1

    sub-float v4, v3, v7

    invoke-virtual {v0, v5, v4}, Landroid/graphics/Path;->moveTo(FF)V

    neg-float v4, v9

    const/4 v10, 0x0

    invoke-virtual {v0, v4, v10}, Landroid/graphics/Path;->rLineTo(FF)V

    sub-float v4, v5, v9

    move-object/from16 p0, p13

    move p1, v4

    move p2, v3

    move p3, v7

    move/from16 p4, v8

    move-object/from16 p5, p12

    invoke-direct/range {p0 .. p5}, Lcom/honeyspace/transition/floating/IconShape$Squircle;->addLeftCurve(FFFFLandroid/graphics/Path;)V

    add-float v11, v1, v1

    invoke-virtual {v0, v10, v11}, Landroid/graphics/Path;->rLineTo(FF)V

    add-float/2addr v6, v1

    move p2, v6

    invoke-direct/range {p0 .. p5}, Lcom/honeyspace/transition/floating/IconShape$Squircle;->addRightCurve(FFFFLandroid/graphics/Path;)V

    add-float v4, v9, v9

    invoke-virtual {v0, v4, v10}, Landroid/graphics/Path;->rLineTo(FF)V

    add-float v4, v5, v9

    neg-float v5, v7

    neg-float v7, v8

    move p1, v4

    move p3, v5

    move/from16 p4, v7

    invoke-direct/range {p0 .. p5}, Lcom/honeyspace/transition/floating/IconShape$Squircle;->addLeftCurve(FFFFLandroid/graphics/Path;)V

    neg-float v6, v1

    sub-float/2addr v6, v1

    invoke-virtual {v0, v10, v6}, Landroid/graphics/Path;->rLineTo(FF)V

    move p2, v3

    invoke-direct/range {p0 .. p5}, Lcom/honeyspace/transition/floating/IconShape$Squircle;->addRightCurve(FFFFLandroid/graphics/Path;)V

    invoke-virtual/range {p12 .. p12}, Landroid/graphics/Path;->close()V

    return-void
.end method


# virtual methods
.method public addToPath(Landroid/graphics/Path;FFF)V
    .locals 7

    const-string v0, "p"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    add-float/2addr p2, p4

    add-float/2addr p3, p4

    iget v0, p0, Lcom/honeyspace/transition/floating/IconShape$Squircle;->radiusRatio:F

    mul-float/2addr v0, p4

    sub-float v0, p4, v0

    sub-float v1, p3, p4

    invoke-virtual {p1, p2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    move-object v1, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, v0

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/transition/floating/IconShape$Squircle;->addLeftCurve(FFFFLandroid/graphics/Path;)V

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/transition/floating/IconShape$Squircle;->addRightCurve(FFFFLandroid/graphics/Path;)V

    neg-float p4, p4

    neg-float v0, v0

    move v4, p4

    move v5, v0

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/transition/floating/IconShape$Squircle;->addLeftCurve(FFFFLandroid/graphics/Path;)V

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/transition/floating/IconShape$Squircle;->addRightCurve(FFFFLandroid/graphics/Path;)V

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    return-void
.end method

.method public newUpdateListener(Landroid/graphics/Rect;Landroid/graphics/Rect;FLandroid/graphics/Path;)Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    .locals 15

    const-string v0, "startRect"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "endRect"

    move-object/from16 v2, p2

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outPath"

    move-object/from16 v11, p4

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v5, v0, v1

    move-object v12, p0

    iget v0, v12, Lcom/honeyspace/transition/floating/IconShape$Squircle;->radiusRatio:F

    mul-float/2addr v0, v5

    sub-float v7, v5, v0

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v6

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v8

    const v0, 0x3f0d4a4e

    mul-float v9, p3, v0

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    sub-float v10, v0, p3

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    sub-float v13, v0, p3

    new-instance v14, Lcom/honeyspace/transition/floating/c;

    move-object v0, v14

    move v1, v3

    move v2, v6

    move v3, v4

    move v4, v8

    move/from16 v6, p3

    move v8, v9

    move v9, v10

    move v10, v13

    invoke-direct/range {v0 .. v12}, Lcom/honeyspace/transition/floating/c;-><init>(FFFFFFFFFFLandroid/graphics/Path;Lcom/honeyspace/transition/floating/IconShape$Squircle;)V

    return-object v14
.end method
