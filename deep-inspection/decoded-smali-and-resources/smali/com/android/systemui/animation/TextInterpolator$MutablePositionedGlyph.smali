.class final Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;
.super Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/animation/TextInterpolator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MutablePositionedGlyph"
.end annotation


# instance fields
.field public font:Landroid/graphics/fonts/Font;

.field private glyphId:I

.field private glyphIndex:I

.field private runLength:I

.field private runStart:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/animation/TextAnimator$PositionedGlyph;-><init>(Lkotlin/jvm/internal/f;)V

    return-void
.end method


# virtual methods
.method public getFont()Landroid/graphics/fonts/Font;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->font:Landroid/graphics/fonts/Font;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "font"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getGlyphId()I
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->glyphId:I

    return p0
.end method

.method public getGlyphIndex()I
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->glyphIndex:I

    return p0
.end method

.method public getRunLength()I
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->runLength:I

    return p0
.end method

.method public getRunStart()I
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->runStart:I

    return p0
.end method

.method public setFont(Landroid/graphics/fonts/Font;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->font:Landroid/graphics/fonts/Font;

    return-void
.end method

.method public setGlyphId(I)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->glyphId:I

    return-void
.end method

.method public setGlyphIndex(I)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->glyphIndex:I

    return-void
.end method

.method public setRunLength(I)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->runLength:I

    return-void
.end method

.method public setRunStart(I)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;->runStart:I

    return-void
.end method
