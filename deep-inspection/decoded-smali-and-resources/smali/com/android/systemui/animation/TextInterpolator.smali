.class public final Lcom/android/systemui/animation/TextInterpolator;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/animation/TextInterpolator$FontRun;,
        Lcom/android/systemui/animation/TextInterpolator$Line;,
        Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;,
        Lcom/android/systemui/animation/TextInterpolator$Run;
    }
.end annotation


# instance fields
.field private final basePaint:Landroid/text/TextPaint;

.field private final fontInterpolator:Lcom/android/systemui/animation/FontInterpolator;

.field private glyphFilter:Lum/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/e;"
        }
    .end annotation
.end field

.field private layout:Landroid/text/Layout;

.field private lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/systemui/animation/TextInterpolator$Line;",
            ">;"
        }
    .end annotation
.end field

.field private progress:F

.field private shapedText:Ljava/lang/String;

.field private final targetPaint:Landroid/text/TextPaint;

.field private final tmpGlyph$delegate:Lmm/d;

.field private final tmpPaint:Landroid/text/TextPaint;

.field private final tmpPaintForGlyph$delegate:Lmm/d;

.field private tmpPositionArray:[F

.field private typefaceCache:Lcom/android/systemui/animation/TypefaceVariantCache;


# direct methods
.method public constructor <init>(Landroid/text/Layout;Lcom/android/systemui/animation/TypefaceVariantCache;Ljava/lang/Integer;)V
    .locals 1

    const-string v0, "layout"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "typefaceCache"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/android/systemui/animation/TextInterpolator;->typefaceCache:Lcom/android/systemui/animation/TypefaceVariantCache;

    .line 3
    new-instance p2, Landroid/text/TextPaint;

    invoke-virtual {p1}, Landroid/text/Layout;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object p2, p0, Lcom/android/systemui/animation/TextInterpolator;->basePaint:Landroid/text/TextPaint;

    .line 4
    new-instance p2, Landroid/text/TextPaint;

    invoke-virtual {p1}, Landroid/text/Layout;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object p2, p0, Lcom/android/systemui/animation/TextInterpolator;->targetPaint:Landroid/text/TextPaint;

    .line 5
    sget-object p2, Lnm/o;->e:Lnm/o;

    iput-object p2, p0, Lcom/android/systemui/animation/TextInterpolator;->lines:Ljava/util/List;

    .line 6
    new-instance p2, Lcom/android/systemui/animation/FontInterpolator;

    invoke-direct {p2, p3}, Lcom/android/systemui/animation/FontInterpolator;-><init>(Ljava/lang/Integer;)V

    iput-object p2, p0, Lcom/android/systemui/animation/TextInterpolator;->fontInterpolator:Lcom/android/systemui/animation/FontInterpolator;

    .line 7
    new-instance p2, Landroid/text/TextPaint;

    invoke-direct {p2}, Landroid/text/TextPaint;-><init>()V

    iput-object p2, p0, Lcom/android/systemui/animation/TextInterpolator;->tmpPaint:Landroid/text/TextPaint;

    .line 8
    sget-object p2, Lcom/android/systemui/animation/TextInterpolator$tmpPaintForGlyph$2;->INSTANCE:Lcom/android/systemui/animation/TextInterpolator$tmpPaintForGlyph$2;

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/animation/TextInterpolator;->tmpPaintForGlyph$delegate:Lmm/d;

    .line 9
    sget-object p2, Lcom/android/systemui/animation/TextInterpolator$tmpGlyph$2;->INSTANCE:Lcom/android/systemui/animation/TextInterpolator$tmpGlyph$2;

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/animation/TextInterpolator;->tmpGlyph$delegate:Lmm/d;

    const/16 p2, 0x14

    new-array p2, p2, [F

    .line 10
    iput-object p2, p0, Lcom/android/systemui/animation/TextInterpolator;->tmpPositionArray:[F

    .line 11
    iput-object p1, p0, Lcom/android/systemui/animation/TextInterpolator;->layout:Landroid/text/Layout;

    const-string p2, ""

    .line 12
    iput-object p2, p0, Lcom/android/systemui/animation/TextInterpolator;->shapedText:Ljava/lang/String;

    .line 13
    invoke-direct {p0, p1}, Lcom/android/systemui/animation/TextInterpolator;->shapeText(Landroid/text/Layout;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/text/Layout;Lcom/android/systemui/animation/TypefaceVariantCache;Ljava/lang/Integer;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 14
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/animation/TextInterpolator;-><init>(Landroid/text/Layout;Lcom/android/systemui/animation/TypefaceVariantCache;Ljava/lang/Integer;)V

    return-void
.end method

.method private final drawFontRun(Landroid/graphics/Canvas;Lcom/android/systemui/animation/TextInterpolator$Run;Lcom/android/systemui/animation/TextInterpolator$FontRun;ILandroid/graphics/Paint;)V
    .locals 15

    move-object v0, p0

    iget-object v1, v0, Lcom/android/systemui/animation/TextInterpolator;->fontInterpolator:Lcom/android/systemui/animation/FontInterpolator;

    invoke-virtual/range {p3 .. p3}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getBaseFont()Landroid/graphics/fonts/Font;

    move-result-object v2

    invoke-virtual/range {p3 .. p3}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getTargetFont()Landroid/graphics/fonts/Font;

    move-result-object v3

    iget v4, v0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/systemui/animation/FontInterpolator;->lerp(Landroid/graphics/fonts/Font;Landroid/graphics/fonts/Font;F)Landroid/graphics/fonts/Font;

    move-result-object v1

    iget-object v2, v0, Lcom/android/systemui/animation/TextInterpolator;->glyphFilter:Lum/e;

    const/4 v3, 0x0

    if-nez v2, :cond_1

    invoke-virtual/range {p3 .. p3}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getStart()I

    move-result v2

    invoke-virtual/range {p3 .. p3}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getEnd()I

    move-result v4

    :goto_0
    if-ge v2, v4, :cond_0

    iget-object v5, v0, Lcom/android/systemui/animation/TextInterpolator;->tmpPositionArray:[F

    add-int/lit8 v6, v3, 0x1

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemui/animation/TextInterpolator$Run;->getBaseX()[F

    move-result-object v7

    aget v7, v7, v2

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemui/animation/TextInterpolator$Run;->getTargetX()[F

    move-result-object v8

    aget v8, v8, v2

    iget v9, v0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    invoke-static {v7, v8, v9}, Landroid/util/MathUtils;->lerp(FFF)F

    move-result v7

    aput v7, v5, v3

    iget-object v3, v0, Lcom/android/systemui/animation/TextInterpolator;->tmpPositionArray:[F

    add-int/lit8 v5, v6, 0x1

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemui/animation/TextInterpolator$Run;->getBaseY()[F

    move-result-object v7

    aget v7, v7, v2

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemui/animation/TextInterpolator$Run;->getTargetY()[F

    move-result-object v8

    aget v8, v8, v2

    iget v9, v0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    invoke-static {v7, v8, v9}, Landroid/util/MathUtils;->lerp(FFF)F

    move-result v7

    aput v7, v3, v6

    add-int/lit8 v2, v2, 0x1

    move v3, v5

    goto :goto_0

    :cond_0
    invoke-virtual/range {p2 .. p2}, Lcom/android/systemui/animation/TextInterpolator$Run;->getGlyphIds()[I

    move-result-object v6

    invoke-virtual/range {p3 .. p3}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getStart()I

    move-result v7

    iget-object v8, v0, Lcom/android/systemui/animation/TextInterpolator;->tmpPositionArray:[F

    const/4 v9, 0x0

    invoke-virtual/range {p3 .. p3}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getLength()I

    move-result v10

    move-object/from16 v5, p1

    move-object v11, v1

    move-object/from16 v12, p5

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Canvas;->drawGlyphs([II[FIILandroid/graphics/fonts/Font;Landroid/graphics/Paint;)V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->setFont(Landroid/graphics/fonts/Font;)V

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v4

    invoke-virtual/range {p3 .. p3}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getStart()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->setRunStart(I)V

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v4

    invoke-virtual/range {p3 .. p3}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getEnd()I

    move-result v5

    invoke-virtual/range {p3 .. p3}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getStart()I

    move-result v6

    sub-int/2addr v5, v6

    invoke-virtual {v4, v5}, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->setRunLength(I)V

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v4

    move/from16 v5, p4

    invoke-virtual {v4, v5}, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->setLineNo(I)V

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpPaintForGlyph()Landroid/text/TextPaint;

    move-result-object v4

    move-object/from16 v13, p5

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    invoke-virtual/range {p3 .. p3}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getStart()I

    move-result v4

    invoke-virtual/range {p3 .. p3}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getStart()I

    move-result v5

    invoke-virtual/range {p3 .. p3}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getEnd()I

    move-result v14

    move v7, v4

    move v4, v5

    move v5, v3

    :goto_1
    if-ge v4, v14, :cond_5

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v6

    invoke-virtual {v6, v4}, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->setGlyphIndex(I)V

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v6

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemui/animation/TextInterpolator$Run;->getGlyphIds()[I

    move-result-object v8

    aget v8, v8, v4

    invoke-virtual {v6, v8}, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->setGlyphId(I)V

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v6

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemui/animation/TextInterpolator$Run;->getBaseX()[F

    move-result-object v8

    aget v8, v8, v4

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemui/animation/TextInterpolator$Run;->getTargetX()[F

    move-result-object v9

    aget v9, v9, v4

    iget v10, v0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    invoke-static {v8, v9, v10}, Landroid/util/MathUtils;->lerp(FFF)F

    move-result v8

    invoke-virtual {v6, v8}, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->setX(F)V

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v6

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemui/animation/TextInterpolator$Run;->getBaseY()[F

    move-result-object v8

    aget v8, v8, v4

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemui/animation/TextInterpolator$Run;->getTargetY()[F

    move-result-object v9

    aget v9, v9, v4

    iget v10, v0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    invoke-static {v8, v9, v10}, Landroid/util/MathUtils;->lerp(FFF)F

    move-result v8

    invoke-virtual {v6, v8}, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->setY(F)V

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v6

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v8

    invoke-virtual {v6, v8}, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->setTextSize(F)V

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v6

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/Paint;->getColor()I

    move-result v8

    invoke-virtual {v6, v8}, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->setColor(I)V

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v6

    iget v8, v0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-interface {v2, v6, v8}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->getTextSize()F

    move-result v6

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v8

    cmpg-float v6, v6, v8

    if-nez v6, :cond_2

    const/4 v6, 0x1

    goto :goto_2

    :cond_2
    move v6, v3

    :goto_2
    if-eqz v6, :cond_3

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->getColor()I

    move-result v6

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/Paint;->getColor()I

    move-result v8

    if-eq v6, v8, :cond_4

    :cond_3
    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpPaintForGlyph()Landroid/text/TextPaint;

    move-result-object v5

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->getTextSize()F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpPaintForGlyph()Landroid/text/TextPaint;

    move-result-object v5

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->getColor()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemui/animation/TextInterpolator$Run;->getGlyphIds()[I

    move-result-object v6

    iget-object v8, v0, Lcom/android/systemui/animation/TextInterpolator;->tmpPositionArray:[F

    const/4 v9, 0x0

    sub-int v10, v4, v7

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpPaintForGlyph()Landroid/text/TextPaint;

    move-result-object v12

    move-object/from16 v5, p1

    move-object v11, v1

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Canvas;->drawGlyphs([II[FIILandroid/graphics/fonts/Font;Landroid/graphics/Paint;)V

    move v5, v3

    move v7, v4

    :cond_4
    iget-object v6, v0, Lcom/android/systemui/animation/TextInterpolator;->tmpPositionArray:[F

    add-int/lit8 v8, v5, 0x1

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->getX()F

    move-result v9

    aput v9, v6, v5

    iget-object v5, v0, Lcom/android/systemui/animation/TextInterpolator;->tmpPositionArray:[F

    add-int/lit8 v6, v8, 0x1

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->getY()F

    move-result v9

    aput v9, v5, v8

    add-int/lit8 v4, v4, 0x1

    move v5, v6

    goto/16 :goto_1

    :cond_5
    invoke-virtual/range {p2 .. p2}, Lcom/android/systemui/animation/TextInterpolator$Run;->getGlyphIds()[I

    move-result-object v6

    iget-object v8, v0, Lcom/android/systemui/animation/TextInterpolator;->tmpPositionArray:[F

    const/4 v9, 0x0

    invoke-virtual/range {p3 .. p3}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getEnd()I

    move-result v2

    sub-int v10, v2, v7

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator;->getTmpPaintForGlyph()Landroid/text/TextPaint;

    move-result-object v12

    move-object/from16 v5, p1

    move-object v11, v1

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Canvas;->drawGlyphs([II[FIILandroid/graphics/fonts/Font;Landroid/graphics/Paint;)V

    return-void
.end method

.method private final getTmpGlyph()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/TextInterpolator;->tmpGlyph$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    return-object p0
.end method

.method private final getTmpPaintForGlyph()Landroid/text/TextPaint;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/TextInterpolator;->tmpPaintForGlyph$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/text/TextPaint;

    return-object p0
.end method

.method private final lerp(Landroid/graphics/Paint;Landroid/graphics/Paint;FLandroid/graphics/Paint;)V
    .locals 1

    invoke-virtual {p4, p1}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSize()F

    move-result p0

    invoke-virtual {p2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    invoke-static {p0, v0, p3}, Landroid/util/MathUtils;->lerp(FFF)F

    move-result p0

    invoke-virtual {p4, p0}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p1}, Landroid/graphics/Paint;->getColor()I

    move-result p0

    invoke-virtual {p2}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    invoke-static {p0, v0, p3}, Lcom/android/internal/graphics/ColorUtils;->blendARGB(IIF)I

    move-result p0

    invoke-virtual {p4, p0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result p0

    invoke-virtual {p2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result p1

    invoke-static {p0, p1, p3}, Landroid/util/MathUtils;->lerp(FFF)F

    move-result p0

    invoke-virtual {p4, p0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method private final shapeText(Landroid/text/Layout;Landroid/text/TextPaint;)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/Layout;",
            "Landroid/text/TextPaint;",
            ")",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Landroid/graphics/text/PositionedGlyphs;",
            ">;>;"
        }
    .end annotation

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 78
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 79
    invoke-virtual {p1}, Landroid/text/Layout;->getLineCount()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    .line 80
    invoke-virtual {p1, v3}, Landroid/text/Layout;->getLineStart(I)I

    move-result v10

    .line 81
    invoke-virtual {p1, v3}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v11

    sub-int v4, v11, v10

    add-int v5, v10, v4

    add-int/lit8 v5, v5, -0x1

    if-le v5, v10, :cond_0

    .line 82
    invoke-virtual {p1}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-ge v5, v6, :cond_0

    invoke-virtual {p1}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    const/16 v6, 0xa

    if-ne v5, v6, :cond_0

    add-int/lit8 v4, v4, -0x1

    :cond_0
    move v6, v4

    .line 83
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 84
    invoke-virtual {p1}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    .line 85
    invoke-virtual {p1}, Landroid/text/Layout;->getTextDirectionHeuristic()Landroid/text/TextDirectionHeuristic;

    move-result-object v7

    .line 86
    new-instance v9, Lcom/android/systemui/animation/TextInterpolator$shapeText$3;

    invoke-direct {v9, v12}, Lcom/android/systemui/animation/TextInterpolator$shapeText$3;-><init>(Ljava/util/List;)V

    move v5, v10

    move-object v8, p2

    invoke-static/range {v4 .. v9}, Landroid/text/TextShaper;->shapeText(Ljava/lang/CharSequence;IILandroid/text/TextDirectionHeuristic;Landroid/text/TextPaint;Landroid/text/TextShaper$GlyphsConsumer;)V

    .line 87
    invoke-interface {v1, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-lez v3, :cond_1

    const-string v4, "\n"

    .line 88
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    :cond_1
    invoke-virtual {p1}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    const-string v5, "layout.text"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v4, v10, v11}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 90
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "text.toString()"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/systemui/animation/TextInterpolator;->shapedText:Ljava/lang/String;

    return-object v1
.end method

.method private final shapeText(Landroid/text/Layout;)V
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1
    iget-object v2, v0, Lcom/android/systemui/animation/TextInterpolator;->basePaint:Landroid/text/TextPaint;

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/animation/TextInterpolator;->shapeText(Landroid/text/Layout;Landroid/text/TextPaint;)Ljava/util/List;

    move-result-object v2

    .line 2
    iget-object v3, v0, Lcom/android/systemui/animation/TextInterpolator;->targetPaint:Landroid/text/TextPaint;

    invoke-direct {v0, v1, v3}, Lcom/android/systemui/animation/TextInterpolator;->shapeText(Landroid/text/Layout;Landroid/text/TextPaint;)Ljava/util/List;

    move-result-object v1

    .line 3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ne v3, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_16

    .line 4
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 5
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 6
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v2, v6}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-static {v1, v6}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-direct {v5, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    move-object v2, v0

    .line 7
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_14

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_14

    .line 8
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    check-cast v7, Ljava/util/List;

    .line 9
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    .line 10
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    .line 11
    new-instance v11, Ljava/util/ArrayList;

    invoke-static {v7, v6}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-static {v8, v6}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-direct {v11, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 12
    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_13

    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_13

    .line 13
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/text/PositionedGlyphs;

    check-cast v6, Landroid/graphics/text/PositionedGlyphs;

    .line 14
    invoke-virtual {v6}, Landroid/graphics/text/PositionedGlyphs;->glyphCount()I

    move-result v8

    invoke-virtual {v7}, Landroid/graphics/text/PositionedGlyphs;->glyphCount()I

    move-result v12

    if-ne v8, v12, :cond_1

    const/4 v8, 0x1

    goto :goto_3

    :cond_1
    const/4 v8, 0x0

    :goto_3
    if-eqz v8, :cond_12

    .line 15
    invoke-virtual {v6}, Landroid/graphics/text/PositionedGlyphs;->glyphCount()I

    move-result v8

    .line 16
    new-array v13, v8, [I

    const/4 v12, 0x0

    :goto_4
    if-ge v12, v8, :cond_4

    .line 17
    invoke-virtual {v6, v12}, Landroid/graphics/text/PositionedGlyphs;->getGlyphId(I)I

    move-result v14

    .line 18
    invoke-virtual {v7, v12}, Landroid/graphics/text/PositionedGlyphs;->getGlyphId(I)I

    move-result v15

    if-ne v14, v15, :cond_2

    const/4 v15, 0x1

    goto :goto_5

    :cond_2
    const/4 v15, 0x0

    :goto_5
    if-eqz v15, :cond_3

    .line 19
    aput v14, v13, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    .line 20
    :cond_3
    iget-object v0, v2, Lcom/android/systemui/animation/TextInterpolator;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const-string v1, "Inconsistent glyph ID at "

    const-string v2, " in line "

    .line 21
    invoke-static {v1, v12, v2, v0}, Landroid/support/v4/media/e;->m(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 22
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 23
    :cond_4
    new-array v14, v8, [F

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v8, :cond_5

    invoke-virtual {v6, v2}, Landroid/graphics/text/PositionedGlyphs;->getGlyphX(I)F

    move-result v12

    aput v12, v14, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 24
    :cond_5
    new-array v15, v8, [F

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v8, :cond_6

    invoke-virtual {v6, v2}, Landroid/graphics/text/PositionedGlyphs;->getGlyphY(I)F

    move-result v12

    aput v12, v15, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 25
    :cond_6
    new-array v2, v8, [F

    const/4 v12, 0x0

    :goto_8
    if-ge v12, v8, :cond_7

    invoke-virtual {v7, v12}, Landroid/graphics/text/PositionedGlyphs;->getGlyphX(I)F

    move-result v16

    aput v16, v2, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_8

    .line 26
    :cond_7
    new-array v12, v8, [F

    const/16 v16, 0x0

    move/from16 v0, v16

    :goto_9
    if-ge v0, v8, :cond_8

    invoke-virtual {v7, v0}, Landroid/graphics/text/PositionedGlyphs;->getGlyphY(I)F

    move-result v16

    aput v16, v12, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 27
    :cond_8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz v8, :cond_11

    move/from16 p1, v1

    const/4 v1, 0x0

    move-object/from16 v19, v3

    .line 28
    invoke-virtual {v6, v1}, Landroid/graphics/text/PositionedGlyphs;->getFont(I)Landroid/graphics/fonts/Font;

    move-result-object v3

    .line 29
    invoke-virtual {v7, v1}, Landroid/graphics/text/PositionedGlyphs;->getFont(I)Landroid/graphics/fonts/Font;

    move-result-object v1

    move-object/from16 v20, v4

    .line 30
    sget-object v4, Lcom/android/systemui/animation/FontInterpolator;->Companion:Lcom/android/systemui/animation/FontInterpolator$Companion;

    move-object/from16 v21, v9

    const-string v9, "baseFont"

    invoke-static {v3, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v22, v10

    const-string v10, "targetFont"

    invoke-static {v1, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v3, v1}, Lcom/android/systemui/animation/FontInterpolator$Companion;->canInterpolate(Landroid/graphics/fonts/Font;Landroid/graphics/fonts/Font;)Z

    move-result v4

    move-object/from16 v16, v12

    const-string v12, ")"

    move-object/from16 v23, v5

    const-string v5, " vs "

    if-eqz v4, :cond_10

    const/4 v4, 0x0

    const/16 v17, 0x1

    move-object/from16 v24, v11

    move v11, v4

    move-object v4, v3

    move/from16 v3, p1

    move/from16 v27, v17

    move-object/from16 v17, v2

    move/from16 v2, v27

    :goto_a
    if-ge v2, v8, :cond_f

    move-object/from16 v18, v15

    .line 31
    invoke-virtual {v6, v2}, Landroid/graphics/text/PositionedGlyphs;->getFont(I)Landroid/graphics/fonts/Font;

    move-result-object v15

    move-object/from16 v25, v6

    .line 32
    invoke-virtual {v7, v2}, Landroid/graphics/text/PositionedGlyphs;->getFont(I)Landroid/graphics/fonts/Font;

    move-result-object v6

    if-eq v4, v15, :cond_c

    if-eq v1, v6, :cond_9

    const/16 v26, 0x1

    goto :goto_b

    :cond_9
    const/16 v26, 0x0

    :goto_b
    if-eqz v26, :cond_b

    move-object/from16 v26, v7

    .line 33
    new-instance v7, Lcom/android/systemui/animation/TextInterpolator$FontRun;

    invoke-direct {v7, v11, v2, v4, v1}, Lcom/android/systemui/animation/TextInterpolator$FontRun;-><init>(IILandroid/graphics/fonts/Font;Landroid/graphics/fonts/Font;)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sub-int v1, v2, v11

    .line 34
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 35
    sget-object v3, Lcom/android/systemui/animation/FontInterpolator;->Companion:Lcom/android/systemui/animation/FontInterpolator$Companion;

    invoke-static {v15, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v15, v6}, Lcom/android/systemui/animation/FontInterpolator$Companion;->canInterpolate(Landroid/graphics/fonts/Font;Landroid/graphics/fonts/Font;)Z

    move-result v3

    if-eqz v3, :cond_a

    move v3, v1

    move v11, v2

    move-object v1, v6

    move-object v4, v15

    goto :goto_d

    .line 36
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot interpolate font at "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 37
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_b
    const-string v0, "Base font has changed at "

    const-string v1, " but target font is unchanged."

    .line 38
    invoke-static {v0, v2, v1}, Landroidx/appcompat/widget/b3;->d(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 39
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_c
    move-object/from16 v26, v7

    if-ne v1, v6, :cond_d

    const/4 v6, 0x1

    goto :goto_c

    :cond_d
    const/4 v6, 0x0

    :goto_c
    if-eqz v6, :cond_e

    :goto_d
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v15, v18

    move-object/from16 v6, v25

    move-object/from16 v7, v26

    goto/16 :goto_a

    :cond_e
    const-string v0, "Base font is unchanged at "

    const-string v1, " but target font has changed."

    .line 40
    invoke-static {v0, v2, v1}, Landroidx/appcompat/widget/b3;->d(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 41
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_f
    move-object/from16 v18, v15

    .line 42
    new-instance v2, Lcom/android/systemui/animation/TextInterpolator$FontRun;

    invoke-direct {v2, v11, v8, v4, v1}, Lcom/android/systemui/animation/TextInterpolator$FontRun;-><init>(IILandroid/graphics/fonts/Font;Landroid/graphics/fonts/Font;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sub-int/2addr v8, v11

    .line 43
    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_e

    .line 44
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Cannot interpolate font at 0 ("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 45
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_11
    move/from16 p1, v1

    move-object/from16 v17, v2

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    move-object/from16 v23, v5

    move-object/from16 v21, v9

    move-object/from16 v22, v10

    move-object/from16 v24, v11

    move-object/from16 v16, v12

    move-object/from16 v18, v15

    .line 46
    :goto_e
    new-instance v2, Lcom/android/systemui/animation/TextInterpolator$Run;

    move-object/from16 v3, v16

    move-object v12, v2

    move-object/from16 v15, v18

    move-object/from16 v16, v17

    move-object/from16 v17, v3

    move-object/from16 v18, v0

    invoke-direct/range {v12 .. v18}, Lcom/android/systemui/animation/TextInterpolator$Run;-><init>([I[F[F[F[FLjava/util/List;)V

    move-object/from16 v0, v24

    .line 47
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, p0

    move-object v11, v0

    move-object/from16 v3, v19

    move-object/from16 v4, v20

    move-object/from16 v9, v21

    move-object/from16 v10, v22

    move-object/from16 v5, v23

    move-object v0, v2

    goto/16 :goto_2

    .line 48
    :cond_12
    iget-object v0, v2, Lcom/android/systemui/animation/TextInterpolator;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const-string v1, "Inconsistent glyph count at line "

    .line 49
    invoke-static {v1, v0}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 50
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_13
    move/from16 p1, v1

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    move-object/from16 v23, v5

    move-object v0, v11

    .line 51
    new-instance v1, Lcom/android/systemui/animation/TextInterpolator$Line;

    invoke-direct {v1, v0}, Lcom/android/systemui/animation/TextInterpolator$Line;-><init>(Ljava/util/List;)V

    move-object/from16 v0, v23

    .line 52
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v6, 0xa

    move/from16 v1, p1

    move-object v5, v0

    move-object/from16 v3, v19

    move-object/from16 v4, v20

    move-object/from16 v0, p0

    goto/16 :goto_1

    :cond_14
    move-object v0, v5

    .line 53
    iput-object v0, v2, Lcom/android/systemui/animation/TextInterpolator;->lines:Ljava/util/List;

    .line 54
    iget-object v0, v2, Lcom/android/systemui/animation/TextInterpolator;->tmpPositionArray:[F

    array-length v0, v0

    mul-int/lit8 v1, v1, 0x2

    if-ge v0, v1, :cond_15

    .line 55
    new-array v0, v1, [F

    iput-object v0, v2, Lcom/android/systemui/animation/TextInterpolator;->tmpPositionArray:[F

    :cond_15
    return-void

    .line 56
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The new layout result has different line count."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final updatePositionsAndFonts(Ljava/util/List;Z)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/util/List<",
            "Landroid/graphics/text/PositionedGlyphs;",
            ">;>;Z)V"
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, v0, Lcom/android/systemui/animation/TextInterpolator;->lines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_f

    iget-object v0, v0, Lcom/android/systemui/animation/TextInterpolator;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v0, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v0

    move-object/from16 v5, p1

    invoke-static {v5, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(I)V

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    check-cast v0, Lcom/android/systemui/animation/TextInterpolator$Line;

    invoke-virtual {v0}, Lcom/android/systemui/animation/TextInterpolator$Line;->getRuns()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v0, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-static {v5, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-direct {v8, v0}, Ljava/util/ArrayList;-><init>(I)V

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/text/PositionedGlyphs;

    check-cast v0, Lcom/android/systemui/animation/TextInterpolator$Run;

    invoke-virtual {v5}, Landroid/graphics/text/PositionedGlyphs;->glyphCount()I

    move-result v9

    invoke-virtual {v0}, Lcom/android/systemui/animation/TextInterpolator$Run;->getGlyphIds()[I

    move-result-object v10

    array-length v10, v10

    if-ne v9, v10, :cond_1

    const/4 v9, 0x1

    goto :goto_3

    :cond_1
    const/4 v9, 0x0

    :goto_3
    if-eqz v9, :cond_c

    invoke-virtual {v0}, Lcom/android/systemui/animation/TextInterpolator$Run;->getFontRuns()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/systemui/animation/TextInterpolator$FontRun;

    invoke-virtual {v10}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getStart()I

    move-result v11

    invoke-virtual {v5, v11}, Landroid/graphics/text/PositionedGlyphs;->getFont(I)Landroid/graphics/fonts/Font;

    move-result-object v11

    invoke-virtual {v10}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getStart()I

    move-result v12

    invoke-virtual {v10}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getEnd()I

    move-result v13

    :goto_5
    if-ge v12, v13, :cond_6

    invoke-virtual {v10}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getStart()I

    move-result v14

    invoke-virtual {v5, v14}, Landroid/graphics/text/PositionedGlyphs;->getGlyphId(I)I

    move-result v14

    invoke-virtual {v0}, Lcom/android/systemui/animation/TextInterpolator$Run;->getGlyphIds()[I

    move-result-object v15

    invoke-virtual {v10}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getStart()I

    move-result v16

    aget v15, v15, v16

    if-ne v14, v15, :cond_2

    const/4 v14, 0x1

    goto :goto_6

    :cond_2
    const/4 v14, 0x0

    :goto_6
    if-eqz v14, :cond_5

    invoke-virtual {v5, v12}, Landroid/graphics/text/PositionedGlyphs;->getFont(I)Landroid/graphics/fonts/Font;

    move-result-object v14

    if-ne v11, v14, :cond_3

    const/4 v14, 0x1

    goto :goto_7

    :cond_3
    const/4 v14, 0x0

    :goto_7
    if-eqz v14, :cond_4

    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    :cond_4
    invoke-virtual {v5, v12}, Landroid/graphics/text/PositionedGlyphs;->getFont(I)Landroid/graphics/fonts/Font;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The new layout has different font run. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " vs "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " at "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_5
    invoke-virtual {v10}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getStart()I

    move-result v0

    const-string v1, "The new layout has different glyph ID at "

    invoke-static {v1, v0}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_6
    sget-object v12, Lcom/android/systemui/animation/FontInterpolator;->Companion:Lcom/android/systemui/animation/FontInterpolator$Companion;

    const-string v13, "newFont"

    invoke-static {v11, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getBaseFont()Landroid/graphics/fonts/Font;

    move-result-object v13

    invoke-virtual {v12, v11, v13}, Lcom/android/systemui/animation/FontInterpolator$Companion;->canInterpolate(Landroid/graphics/fonts/Font;Landroid/graphics/fonts/Font;)Z

    move-result v12

    if-eqz v12, :cond_8

    if-eqz p2, :cond_7

    invoke-virtual {v10, v11}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->setBaseFont(Landroid/graphics/fonts/Font;)V

    goto/16 :goto_4

    :cond_7
    invoke-virtual {v10, v11}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->setTargetFont(Landroid/graphics/fonts/Font;)V

    goto/16 :goto_4

    :cond_8
    invoke-virtual {v10}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getBaseFont()Landroid/graphics/fonts/Font;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "New font cannot be interpolated with existing font. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_9
    if-eqz p2, :cond_a

    invoke-virtual {v0}, Lcom/android/systemui/animation/TextInterpolator$Run;->getBaseX()[F

    move-result-object v9

    array-length v9, v9

    const/4 v10, 0x0

    :goto_8
    if-ge v10, v9, :cond_b

    invoke-virtual {v0}, Lcom/android/systemui/animation/TextInterpolator$Run;->getBaseX()[F

    move-result-object v11

    invoke-virtual {v5, v10}, Landroid/graphics/text/PositionedGlyphs;->getGlyphX(I)F

    move-result v12

    aput v12, v11, v10

    invoke-virtual {v0}, Lcom/android/systemui/animation/TextInterpolator$Run;->getBaseY()[F

    move-result-object v11

    invoke-virtual {v5, v10}, Landroid/graphics/text/PositionedGlyphs;->getGlyphY(I)F

    move-result v12

    aput v12, v11, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    :cond_a
    invoke-virtual {v0}, Lcom/android/systemui/animation/TextInterpolator$Run;->getBaseX()[F

    move-result-object v9

    array-length v9, v9

    const/4 v10, 0x0

    :goto_9
    if-ge v10, v9, :cond_b

    invoke-virtual {v0}, Lcom/android/systemui/animation/TextInterpolator$Run;->getTargetX()[F

    move-result-object v11

    invoke-virtual {v5, v10}, Landroid/graphics/text/PositionedGlyphs;->getGlyphX(I)F

    move-result v12

    aput v12, v11, v10

    invoke-virtual {v0}, Lcom/android/systemui/animation/TextInterpolator$Run;->getTargetY()[F

    move-result-object v11

    invoke-virtual {v5, v10}, Landroid/graphics/text/PositionedGlyphs;->getGlyphY(I)F

    move-result v12

    aput v12, v11, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_9

    :cond_b
    sget-object v0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The new layout has different glyph count."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :cond_e
    return-void

    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The new layout result has different line count."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;)V
    .locals 12

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/systemui/animation/TextInterpolator;->basePaint:Landroid/text/TextPaint;

    iget-object v1, p0, Lcom/android/systemui/animation/TextInterpolator;->targetPaint:Landroid/text/TextPaint;

    iget v2, p0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    iget-object v3, p0, Lcom/android/systemui/animation/TextInterpolator;->tmpPaint:Landroid/text/TextPaint;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/systemui/animation/TextInterpolator;->lerp(Landroid/graphics/Paint;Landroid/graphics/Paint;FLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/android/systemui/animation/TextInterpolator;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v8, v1, 0x1

    if-ltz v1, :cond_2

    check-cast v2, Lcom/android/systemui/animation/TextInterpolator$Line;

    invoke-virtual {v2}, Lcom/android/systemui/animation/TextInterpolator$Line;->getRuns()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/android/systemui/animation/TextInterpolator$Run;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/animation/TextInterpolator;->getLayout()Landroid/text/Layout;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/android/systemui/animation/TextInterpolatorKt;->access$getDrawOrigin(Landroid/text/Layout;I)F

    move-result v2

    invoke-virtual {p0}, Lcom/android/systemui/animation/TextInterpolator;->getLayout()Landroid/text/Layout;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/text/Layout;->getLineBaseline(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v10}, Lcom/android/systemui/animation/TextInterpolator$Run;->getFontRuns()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/android/systemui/animation/TextInterpolator$FontRun;

    iget-object v7, p0, Lcom/android/systemui/animation/TextInterpolator;->tmpPaint:Landroid/text/TextPaint;

    move-object v2, p0

    move-object v3, p1

    move-object v4, v10

    move v6, v1

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/animation/TextInterpolator;->drawFontRun(Landroid/graphics/Canvas;Lcom/android/systemui/animation/TextInterpolator$Run;Lcom/android/systemui/animation/TextInterpolator$FontRun;ILandroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    throw p0

    :cond_1
    move v1, v8

    goto :goto_0

    :cond_2
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :cond_3
    return-void
.end method

.method public final getBasePaint()Landroid/text/TextPaint;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/TextInterpolator;->basePaint:Landroid/text/TextPaint;

    return-object p0
.end method

.method public final getGlyphFilter()Lum/e;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/e;"
        }
    .end annotation

    iget-object p0, p0, Lcom/android/systemui/animation/TextInterpolator;->glyphFilter:Lum/e;

    return-object p0
.end method

.method public final getLayout()Landroid/text/Layout;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/TextInterpolator;->layout:Landroid/text/Layout;

    return-object p0
.end method

.method public final getProgress()F
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    return p0
.end method

.method public final getShapedText()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/TextInterpolator;->shapedText:Ljava/lang/String;

    return-object p0
.end method

.method public final getTargetPaint()Landroid/text/TextPaint;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/TextInterpolator;->targetPaint:Landroid/text/TextPaint;

    return-object p0
.end method

.method public final getTypefaceCache()Lcom/android/systemui/animation/TypefaceVariantCache;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/TextInterpolator;->typefaceCache:Lcom/android/systemui/animation/TypefaceVariantCache;

    return-object p0
.end method

.method public final onBasePaintModified()V
    .locals 2

    invoke-virtual {p0}, Lcom/android/systemui/animation/TextInterpolator;->getLayout()Landroid/text/Layout;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/animation/TextInterpolator;->basePaint:Landroid/text/TextPaint;

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/animation/TextInterpolator;->shapeText(Landroid/text/Layout;Landroid/text/TextPaint;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/animation/TextInterpolator;->updatePositionsAndFonts(Ljava/util/List;Z)V

    return-void
.end method

.method public final onTargetPaintModified()V
    .locals 2

    invoke-virtual {p0}, Lcom/android/systemui/animation/TextInterpolator;->getLayout()Landroid/text/Layout;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/animation/TextInterpolator;->targetPaint:Landroid/text/TextPaint;

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/animation/TextInterpolator;->shapeText(Landroid/text/Layout;Landroid/text/TextPaint;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/animation/TextInterpolator;->updatePositionsAndFonts(Ljava/util/List;Z)V

    return-void
.end method

.method public final rebase()V
    .locals 11

    iget v0, p0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    if-eqz v2, :cond_1

    return-void

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v0, v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    if-eqz v3, :cond_3

    iget-object v0, p0, Lcom/android/systemui/animation/TextInterpolator;->basePaint:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/android/systemui/animation/TextInterpolator;->targetPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    goto :goto_2

    :cond_3
    iget-object v2, p0, Lcom/android/systemui/animation/TextInterpolator;->basePaint:Landroid/text/TextPaint;

    iget-object v3, p0, Lcom/android/systemui/animation/TextInterpolator;->targetPaint:Landroid/text/TextPaint;

    iget-object v5, p0, Lcom/android/systemui/animation/TextInterpolator;->tmpPaint:Landroid/text/TextPaint;

    invoke-direct {p0, v2, v3, v0, v5}, Lcom/android/systemui/animation/TextInterpolator;->lerp(Landroid/graphics/Paint;Landroid/graphics/Paint;FLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/android/systemui/animation/TextInterpolator;->basePaint:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/android/systemui/animation/TextInterpolator;->tmpPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    :goto_2
    iget-object v0, p0, Lcom/android/systemui/animation/TextInterpolator;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/animation/TextInterpolator$Line;

    invoke-virtual {v2}, Lcom/android/systemui/animation/TextInterpolator$Line;->getRuns()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/animation/TextInterpolator$Run;

    invoke-virtual {v3}, Lcom/android/systemui/animation/TextInterpolator$Run;->getBaseX()[F

    move-result-object v5

    array-length v5, v5

    move v6, v4

    :goto_3
    if-ge v6, v5, :cond_6

    invoke-virtual {v3}, Lcom/android/systemui/animation/TextInterpolator$Run;->getBaseX()[F

    move-result-object v7

    invoke-virtual {v3}, Lcom/android/systemui/animation/TextInterpolator$Run;->getBaseX()[F

    move-result-object v8

    aget v8, v8, v6

    invoke-virtual {v3}, Lcom/android/systemui/animation/TextInterpolator$Run;->getTargetX()[F

    move-result-object v9

    aget v9, v9, v6

    iget v10, p0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    invoke-static {v8, v9, v10}, Landroid/util/MathUtils;->lerp(FFF)F

    move-result v8

    aput v8, v7, v6

    invoke-virtual {v3}, Lcom/android/systemui/animation/TextInterpolator$Run;->getBaseY()[F

    move-result-object v7

    invoke-virtual {v3}, Lcom/android/systemui/animation/TextInterpolator$Run;->getBaseY()[F

    move-result-object v8

    aget v8, v8, v6

    invoke-virtual {v3}, Lcom/android/systemui/animation/TextInterpolator$Run;->getTargetY()[F

    move-result-object v9

    aget v9, v9, v6

    iget v10, p0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    invoke-static {v8, v9, v10}, Landroid/util/MathUtils;->lerp(FFF)F

    move-result v8

    aput v8, v7, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_6
    invoke-virtual {v3}, Lcom/android/systemui/animation/TextInterpolator$Run;->getFontRuns()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/animation/TextInterpolator$FontRun;

    iget-object v6, p0, Lcom/android/systemui/animation/TextInterpolator;->fontInterpolator:Lcom/android/systemui/animation/FontInterpolator;

    invoke-virtual {v5}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getBaseFont()Landroid/graphics/fonts/Font;

    move-result-object v7

    invoke-virtual {v5}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getTargetFont()Landroid/graphics/fonts/Font;

    move-result-object v8

    iget v9, p0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    invoke-virtual {v6, v7, v8, v9}, Lcom/android/systemui/animation/FontInterpolator;->lerp(Landroid/graphics/fonts/Font;Landroid/graphics/fonts/Font;F)Landroid/graphics/fonts/Font;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->setBaseFont(Landroid/graphics/fonts/Font;)V

    invoke-virtual {v5}, Lcom/android/systemui/animation/TextInterpolator$FontRun;->getBaseFont()Landroid/graphics/fonts/Font;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/fonts/Font;->getAxes()[Landroid/graphics/fonts/FontVariationAxis;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/fonts/FontVariationAxis;->toFontVariationSettings([Landroid/graphics/fonts/FontVariationAxis;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/android/systemui/animation/TextInterpolator;->basePaint:Landroid/text/TextPaint;

    iget-object v7, p0, Lcom/android/systemui/animation/TextInterpolator;->typefaceCache:Lcom/android/systemui/animation/TypefaceVariantCache;

    invoke-interface {v7, v5}, Lcom/android/systemui/animation/TypefaceVariantCache;->getTypefaceForVariant(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    goto :goto_4

    :cond_7
    iput v1, p0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    return-void
.end method

.method public final setGlyphFilter(Lum/e;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/android/systemui/animation/TextInterpolator;->glyphFilter:Lum/e;

    return-void
.end method

.method public final setLayout(Landroid/text/Layout;)V
    .locals 1

    const-string v0, "value"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/systemui/animation/TextInterpolator;->layout:Landroid/text/Layout;

    invoke-direct {p0, p1}, Lcom/android/systemui/animation/TextInterpolator;->shapeText(Landroid/text/Layout;)V

    return-void
.end method

.method public final setProgress(F)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/animation/TextInterpolator;->progress:F

    return-void
.end method

.method public final setTypefaceCache(Lcom/android/systemui/animation/TypefaceVariantCache;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/systemui/animation/TextInterpolator;->typefaceCache:Lcom/android/systemui/animation/TypefaceVariantCache;

    return-void
.end method
