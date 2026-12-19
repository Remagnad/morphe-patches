.class public abstract Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/animation/TextAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "PositionedGlyph"
.end annotation


# instance fields
.field private color:I

.field private lineNo:I

.field private textSize:F

.field private x:F

.field private y:F


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;-><init>()V

    return-void
.end method


# virtual methods
.method public final getColor()I
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->color:I

    return p0
.end method

.method public abstract getFont()Landroid/graphics/fonts/Font;
.end method

.method public abstract getGlyphId()I
.end method

.method public abstract getGlyphIndex()I
.end method

.method public final getLineNo()I
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->lineNo:I

    return p0
.end method

.method public abstract getRunLength()I
.end method

.method public abstract getRunStart()I
.end method

.method public final getTextSize()F
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->textSize:F

    return p0
.end method

.method public final getX()F
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->x:F

    return p0
.end method

.method public final getY()F
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->y:F

    return p0
.end method

.method public final setColor(I)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->color:I

    return-void
.end method

.method public abstract setFont(Landroid/graphics/fonts/Font;)V
.end method

.method public abstract setGlyphId(I)V
.end method

.method public abstract setGlyphIndex(I)V
.end method

.method public final setLineNo(I)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->lineNo:I

    return-void
.end method

.method public abstract setRunLength(I)V
.end method

.method public abstract setRunStart(I)V
.end method

.method public final setTextSize(F)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->textSize:F

    return-void
.end method

.method public final setX(F)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->x:F

    return-void
.end method

.method public final setY(F)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;->y:F

    return-void
.end method
