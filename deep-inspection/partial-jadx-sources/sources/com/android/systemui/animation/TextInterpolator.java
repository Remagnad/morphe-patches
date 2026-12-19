package com.android.systemui.animation;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.fonts.Font;
import android.graphics.fonts.FontVariationAxis;
import android.graphics.text.PositionedGlyphs;
import android.text.Layout;
import android.text.TextPaint;
import android.text.TextShaper;
import android.util.MathUtils;
import androidx.appcompat.widget.b3;
import cn.n;
import com.android.internal.graphics.ColorUtils;
import com.honeyspace.common.constants.ParserConstants;
import gi.k;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.f;
import mm.d;
import nm.o;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class TextInterpolator {
    private final TextPaint basePaint;
    private final FontInterpolator fontInterpolator;
    private e glyphFilter;
    private Layout layout;
    private List<Line> lines;
    private float progress;
    private String shapedText;
    private final TextPaint targetPaint;
    private final d tmpGlyph$delegate;
    private final TextPaint tmpPaint;
    private final d tmpPaintForGlyph$delegate;
    private float[] tmpPositionArray;
    private TypefaceVariantCache typefaceCache;

    public static final class FontRun {
        private Font baseFont;
        private final int end;
        private final int start;
        private Font targetFont;

        public FontRun(int i6, int i10, Font font, Font font2) {
            k.m(font, "baseFont");
            k.m(font2, "targetFont");
            this.start = i6;
            this.end = i10;
            this.baseFont = font;
            this.targetFont = font2;
        }

        public static /* synthetic */ FontRun copy$default(FontRun fontRun, int i6, int i10, Font font, Font font2, int i11, Object obj) {
            if ((i11 & 1) != 0) {
                i6 = fontRun.start;
            }
            if ((i11 & 2) != 0) {
                i10 = fontRun.end;
            }
            if ((i11 & 4) != 0) {
                font = fontRun.baseFont;
            }
            if ((i11 & 8) != 0) {
                font2 = fontRun.targetFont;
            }
            return fontRun.copy(i6, i10, font, font2);
        }

        public final int component1() {
            return this.start;
        }

        public final int component2() {
            return this.end;
        }

        public final Font component3() {
            return this.baseFont;
        }

        public final Font component4() {
            return this.targetFont;
        }

        public final FontRun copy(int i6, int i10, Font font, Font font2) {
            k.m(font, "baseFont");
            k.m(font2, "targetFont");
            return new FontRun(i6, i10, font, font2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof FontRun)) {
                return false;
            }
            FontRun fontRun = (FontRun) obj;
            return this.start == fontRun.start && this.end == fontRun.end && k.d(this.baseFont, fontRun.baseFont) && k.d(this.targetFont, fontRun.targetFont);
        }

        public final Font getBaseFont() {
            return this.baseFont;
        }

        public final int getEnd() {
            return this.end;
        }

        public final int getLength() {
            return this.end - this.start;
        }

        public final int getStart() {
            return this.start;
        }

        public final Font getTargetFont() {
            return this.targetFont;
        }

        public int hashCode() {
            return this.targetFont.hashCode() + ((this.baseFont.hashCode() + i4.e.e(this.end, Integer.hashCode(this.start) * 31, 31)) * 31);
        }

        public final void setBaseFont(Font font) {
            k.m(font, "<set-?>");
            this.baseFont = font;
        }

        public final void setTargetFont(Font font) {
            k.m(font, "<set-?>");
            this.targetFont = font;
        }

        public String toString() {
            int i6 = this.start;
            int i10 = this.end;
            Font font = this.baseFont;
            Font font2 = this.targetFont;
            StringBuilder sbS = android.support.v4.media.e.s("FontRun(start=", i6, ", end=", i10, ", baseFont=");
            sbS.append(font);
            sbS.append(", targetFont=");
            sbS.append(font2);
            sbS.append(")");
            return sbS.toString();
        }
    }

    public static final class Line {
        private final List<Run> runs;

        public Line(List<Run> list) {
            k.m(list, "runs");
            this.runs = list;
        }

        public final List<Run> getRuns() {
            return this.runs;
        }
    }

    public static final class MutablePositionedGlyph extends TextAnimator.PositionedGlyph {
        public Font font;
        private int glyphId;
        private int glyphIndex;
        private int runLength;
        private int runStart;

        public MutablePositionedGlyph() {
            super(null);
        }

        @Override // com.android.systemui.animation.TextAnimator.PositionedGlyph
        public Font getFont() {
            Font font = this.font;
            if (font != null) {
                return font;
            }
            k.Z("font");
            throw null;
        }

        @Override // com.android.systemui.animation.TextAnimator.PositionedGlyph
        public int getGlyphId() {
            return this.glyphId;
        }

        @Override // com.android.systemui.animation.TextAnimator.PositionedGlyph
        public int getGlyphIndex() {
            return this.glyphIndex;
        }

        @Override // com.android.systemui.animation.TextAnimator.PositionedGlyph
        public int getRunLength() {
            return this.runLength;
        }

        @Override // com.android.systemui.animation.TextAnimator.PositionedGlyph
        public int getRunStart() {
            return this.runStart;
        }

        @Override // com.android.systemui.animation.TextAnimator.PositionedGlyph
        public void setFont(Font font) {
            k.m(font, "<set-?>");
            this.font = font;
        }

        @Override // com.android.systemui.animation.TextAnimator.PositionedGlyph
        public void setGlyphId(int i6) {
            this.glyphId = i6;
        }

        @Override // com.android.systemui.animation.TextAnimator.PositionedGlyph
        public void setGlyphIndex(int i6) {
            this.glyphIndex = i6;
        }

        @Override // com.android.systemui.animation.TextAnimator.PositionedGlyph
        public void setRunLength(int i6) {
            this.runLength = i6;
        }

        @Override // com.android.systemui.animation.TextAnimator.PositionedGlyph
        public void setRunStart(int i6) {
            this.runStart = i6;
        }
    }

    public static final class Run {
        private final float[] baseX;
        private final float[] baseY;
        private final List<FontRun> fontRuns;
        private final int[] glyphIds;
        private final float[] targetX;
        private final float[] targetY;

        public Run(int[] iArr, float[] fArr, float[] fArr2, float[] fArr3, float[] fArr4, List<FontRun> list) {
            k.m(iArr, "glyphIds");
            k.m(fArr, "baseX");
            k.m(fArr2, "baseY");
            k.m(fArr3, "targetX");
            k.m(fArr4, "targetY");
            k.m(list, "fontRuns");
            this.glyphIds = iArr;
            this.baseX = fArr;
            this.baseY = fArr2;
            this.targetX = fArr3;
            this.targetY = fArr4;
            this.fontRuns = list;
        }

        public final float[] getBaseX() {
            return this.baseX;
        }

        public final float[] getBaseY() {
            return this.baseY;
        }

        public final List<FontRun> getFontRuns() {
            return this.fontRuns;
        }

        public final int[] getGlyphIds() {
            return this.glyphIds;
        }

        public final float[] getTargetX() {
            return this.targetX;
        }

        public final float[] getTargetY() {
            return this.targetY;
        }
    }

    public TextInterpolator(Layout layout, TypefaceVariantCache typefaceVariantCache, Integer num) {
        k.m(layout, "layout");
        k.m(typefaceVariantCache, "typefaceCache");
        this.typefaceCache = typefaceVariantCache;
        this.basePaint = new TextPaint(layout.getPaint());
        this.targetPaint = new TextPaint(layout.getPaint());
        this.lines = o.f18313e;
        this.fontInterpolator = new FontInterpolator(num);
        this.tmpPaint = new TextPaint();
        this.tmpPaintForGlyph$delegate = k.G(TextInterpolator$tmpPaintForGlyph$2.INSTANCE);
        this.tmpGlyph$delegate = k.G(TextInterpolator$tmpGlyph$2.INSTANCE);
        this.tmpPositionArray = new float[20];
        this.layout = layout;
        this.shapedText = "";
        shapeText(layout);
    }

    private final void drawFontRun(Canvas canvas, Run run, FontRun fontRun, int i6, Paint paint) throws IOException {
        Font fontLerp = this.fontInterpolator.lerp(fontRun.getBaseFont(), fontRun.getTargetFont(), this.progress);
        e eVar = this.glyphFilter;
        int i10 = 0;
        if (eVar == null) {
            int start = fontRun.getStart();
            int end = fontRun.getEnd();
            while (start < end) {
                int i11 = i10 + 1;
                this.tmpPositionArray[i10] = MathUtils.lerp(run.getBaseX()[start], run.getTargetX()[start], this.progress);
                this.tmpPositionArray[i11] = MathUtils.lerp(run.getBaseY()[start], run.getTargetY()[start], this.progress);
                start++;
                i10 = i11 + 1;
            }
            canvas.drawGlyphs(run.getGlyphIds(), fontRun.getStart(), this.tmpPositionArray, 0, fontRun.getLength(), fontLerp, paint);
            return;
        }
        getTmpGlyph().setFont(fontLerp);
        getTmpGlyph().setRunStart(fontRun.getStart());
        getTmpGlyph().setRunLength(fontRun.getEnd() - fontRun.getStart());
        getTmpGlyph().setLineNo(i6);
        getTmpPaintForGlyph().set(paint);
        int start2 = fontRun.getStart();
        int start3 = fontRun.getStart();
        int end2 = fontRun.getEnd();
        int i12 = start2;
        int i13 = start3;
        int i14 = 0;
        while (i13 < end2) {
            getTmpGlyph().setGlyphIndex(i13);
            getTmpGlyph().setGlyphId(run.getGlyphIds()[i13]);
            getTmpGlyph().setX(MathUtils.lerp(run.getBaseX()[i13], run.getTargetX()[i13], this.progress));
            getTmpGlyph().setY(MathUtils.lerp(run.getBaseY()[i13], run.getTargetY()[i13], this.progress));
            getTmpGlyph().setTextSize(paint.getTextSize());
            getTmpGlyph().setColor(paint.getColor());
            eVar.invoke(getTmpGlyph(), Float.valueOf(this.progress));
            if (!(getTmpGlyph().getTextSize() == paint.getTextSize()) || getTmpGlyph().getColor() != paint.getColor()) {
                getTmpPaintForGlyph().setTextSize(getTmpGlyph().getTextSize());
                getTmpPaintForGlyph().setColor(getTmpGlyph().getColor());
                canvas.drawGlyphs(run.getGlyphIds(), i12, this.tmpPositionArray, 0, i13 - i12, fontLerp, getTmpPaintForGlyph());
                i14 = 0;
                i12 = i13;
            }
            int i15 = i14 + 1;
            this.tmpPositionArray[i14] = getTmpGlyph().getX();
            this.tmpPositionArray[i15] = getTmpGlyph().getY();
            i13++;
            i14 = i15 + 1;
        }
        canvas.drawGlyphs(run.getGlyphIds(), i12, this.tmpPositionArray, 0, fontRun.getEnd() - i12, fontLerp, getTmpPaintForGlyph());
    }

    private final MutablePositionedGlyph getTmpGlyph() {
        return (MutablePositionedGlyph) this.tmpGlyph$delegate.getValue();
    }

    private final TextPaint getTmpPaintForGlyph() {
        return (TextPaint) this.tmpPaintForGlyph$delegate.getValue();
    }

    private final void lerp(Paint paint, Paint paint2, float f10, Paint paint3) {
        paint3.set(paint);
        paint3.setTextSize(MathUtils.lerp(paint.getTextSize(), paint2.getTextSize(), f10));
        paint3.setColor(ColorUtils.blendARGB(paint.getColor(), paint2.getColor(), f10));
        paint3.setStrokeWidth(MathUtils.lerp(paint.getStrokeWidth(), paint2.getStrokeWidth(), f10));
    }

    private final void shapeText(Layout layout) {
        float[] fArr;
        List<List<PositionedGlyphs>> listShapeText = shapeText(layout, this.basePaint);
        List<List<PositionedGlyphs>> listShapeText2 = shapeText(layout, this.targetPaint);
        if (!(listShapeText.size() == listShapeText2.size())) {
            throw new IllegalArgumentException("The new layout result has different line count.".toString());
        }
        Iterator it = listShapeText.iterator();
        Iterator it2 = listShapeText2.iterator();
        int i6 = 10;
        ArrayList arrayList = new ArrayList(Math.min(n.u0(listShapeText, 10), n.u0(listShapeText2, 10)));
        int iMax = 0;
        TextInterpolator textInterpolator = this;
        while (it.hasNext() && it2.hasNext()) {
            Object next = it.next();
            List list = (List) it2.next();
            List list2 = (List) next;
            Iterator it3 = list2.iterator();
            Iterator it4 = list.iterator();
            ArrayList arrayList2 = new ArrayList(Math.min(n.u0(list2, i6), n.u0(list, i6)));
            while (it3.hasNext() && it4.hasNext()) {
                Object next2 = it3.next();
                PositionedGlyphs positionedGlyphs = (PositionedGlyphs) it4.next();
                PositionedGlyphs positionedGlyphs2 = (PositionedGlyphs) next2;
                if (!(positionedGlyphs2.glyphCount() == positionedGlyphs.glyphCount())) {
                    throw new IllegalArgumentException(android.support.v4.media.e.l("Inconsistent glyph count at line ", textInterpolator.lines.size()).toString());
                }
                int iGlyphCount = positionedGlyphs2.glyphCount();
                int[] iArr = new int[iGlyphCount];
                for (int i10 = 0; i10 < iGlyphCount; i10++) {
                    int glyphId = positionedGlyphs2.getGlyphId(i10);
                    if (!(glyphId == positionedGlyphs.getGlyphId(i10))) {
                        throw new IllegalArgumentException(android.support.v4.media.e.m("Inconsistent glyph ID at ", i10, " in line ", textInterpolator.lines.size()).toString());
                    }
                    iArr[i10] = glyphId;
                }
                float[] fArr2 = new float[iGlyphCount];
                for (int i11 = 0; i11 < iGlyphCount; i11++) {
                    fArr2[i11] = positionedGlyphs2.getGlyphX(i11);
                }
                float[] fArr3 = new float[iGlyphCount];
                for (int i12 = 0; i12 < iGlyphCount; i12++) {
                    fArr3[i12] = positionedGlyphs2.getGlyphY(i12);
                }
                float[] fArr4 = new float[iGlyphCount];
                for (int i13 = 0; i13 < iGlyphCount; i13++) {
                    fArr4[i13] = positionedGlyphs.getGlyphX(i13);
                }
                float[] fArr5 = new float[iGlyphCount];
                for (int i14 = 0; i14 < iGlyphCount; i14++) {
                    fArr5[i14] = positionedGlyphs.getGlyphY(i14);
                }
                ArrayList arrayList3 = new ArrayList();
                if (iGlyphCount != 0) {
                    int i15 = iMax;
                    Font font = positionedGlyphs2.getFont(0);
                    Font font2 = positionedGlyphs.getFont(0);
                    FontInterpolator.Companion companion = FontInterpolator.Companion;
                    k.l(font, "baseFont");
                    k.l(font2, "targetFont");
                    if (!companion.canInterpolate(font, font2)) {
                        throw new IllegalArgumentException(("Cannot interpolate font at 0 (" + font + " vs " + font2 + ")").toString());
                    }
                    int i16 = 0;
                    Font font3 = font;
                    int i17 = i15;
                    int i18 = 1;
                    while (i18 < iGlyphCount) {
                        float[] fArr6 = fArr3;
                        Font font4 = positionedGlyphs2.getFont(i18);
                        PositionedGlyphs positionedGlyphs3 = positionedGlyphs2;
                        Font font5 = positionedGlyphs.getFont(i18);
                        if (font3 != font4) {
                            if (!(font2 != font5)) {
                                throw new IllegalArgumentException(b3.d("Base font has changed at ", i18, " but target font is unchanged.").toString());
                            }
                            arrayList3.add(new FontRun(i16, i18, font3, font2));
                            int iMax2 = Math.max(i17, i18 - i16);
                            FontInterpolator.Companion companion2 = FontInterpolator.Companion;
                            k.l(font4, "baseFont");
                            k.l(font5, "targetFont");
                            if (!companion2.canInterpolate(font4, font5)) {
                                throw new IllegalArgumentException(("Cannot interpolate font at " + i18 + " (" + font4 + " vs " + font5 + ")").toString());
                            }
                            i17 = iMax2;
                            i16 = i18;
                            font2 = font5;
                            font3 = font4;
                        } else {
                            if (!(font2 == font5)) {
                                throw new IllegalArgumentException(b3.d("Base font is unchanged at ", i18, " but target font has changed.").toString());
                            }
                        }
                        i18++;
                        fArr3 = fArr6;
                        positionedGlyphs2 = positionedGlyphs3;
                        positionedGlyphs = positionedGlyphs;
                    }
                    fArr = fArr3;
                    arrayList3.add(new FontRun(i16, iGlyphCount, font3, font2));
                    iMax = Math.max(i17, iGlyphCount - i16);
                } else {
                    fArr = fArr3;
                }
                Run run = new Run(iArr, fArr2, fArr, fArr4, fArr5, arrayList3);
                ArrayList arrayList4 = arrayList2;
                arrayList4.add(run);
                textInterpolator = this;
                arrayList2 = arrayList4;
                it = it;
                it2 = it2;
                it3 = it3;
                it4 = it4;
                arrayList = arrayList;
            }
            ArrayList arrayList5 = arrayList;
            arrayList5.add(new Line(arrayList2));
            i6 = 10;
            iMax = iMax;
            arrayList = arrayList5;
            it = it;
            it2 = it2;
        }
        textInterpolator.lines = arrayList;
        int i19 = iMax * 2;
        if (textInterpolator.tmpPositionArray.length < i19) {
            textInterpolator.tmpPositionArray = new float[i19];
        }
    }

    private final void updatePositionsAndFonts(List<? extends List<PositionedGlyphs>> list, boolean z2) {
        if (!(list.size() == this.lines.size())) {
            throw new IllegalStateException("The new layout result has different line count.".toString());
        }
        List<Line> list2 = this.lines;
        Iterator<T> it = list2.iterator();
        Iterator<T> it2 = list.iterator();
        ArrayList arrayList = new ArrayList(Math.min(n.u0(list2, 10), n.u0(list, 10)));
        while (it.hasNext() && it2.hasNext()) {
            Object next = it.next();
            List list3 = (List) it2.next();
            List<Run> runs = ((Line) next).getRuns();
            Iterator<T> it3 = runs.iterator();
            Iterator it4 = list3.iterator();
            ArrayList arrayList2 = new ArrayList(Math.min(n.u0(runs, 10), n.u0(list3, 10)));
            while (it3.hasNext() && it4.hasNext()) {
                Object next2 = it3.next();
                PositionedGlyphs positionedGlyphs = (PositionedGlyphs) it4.next();
                Run run = (Run) next2;
                if (!(positionedGlyphs.glyphCount() == run.getGlyphIds().length)) {
                    throw new IllegalArgumentException("The new layout has different glyph count.".toString());
                }
                for (FontRun fontRun : run.getFontRuns()) {
                    Font font = positionedGlyphs.getFont(fontRun.getStart());
                    int end = fontRun.getEnd();
                    for (int start = fontRun.getStart(); start < end; start++) {
                        if (!(positionedGlyphs.getGlyphId(fontRun.getStart()) == run.getGlyphIds()[fontRun.getStart()])) {
                            throw new IllegalArgumentException(android.support.v4.media.e.l("The new layout has different glyph ID at ", fontRun.getStart()).toString());
                        }
                        if (!(font == positionedGlyphs.getFont(start))) {
                            throw new IllegalArgumentException(("The new layout has different font run. " + font + " vs " + positionedGlyphs.getFont(start) + " at " + start).toString());
                        }
                    }
                    FontInterpolator.Companion companion = FontInterpolator.Companion;
                    k.l(font, "newFont");
                    if (!companion.canInterpolate(font, fontRun.getBaseFont())) {
                        throw new IllegalArgumentException(("New font cannot be interpolated with existing font. " + font + ", " + fontRun.getBaseFont()).toString());
                    }
                    if (z2) {
                        fontRun.setBaseFont(font);
                    } else {
                        fontRun.setTargetFont(font);
                    }
                }
                if (z2) {
                    int length = run.getBaseX().length;
                    for (int i6 = 0; i6 < length; i6++) {
                        run.getBaseX()[i6] = positionedGlyphs.getGlyphX(i6);
                        run.getBaseY()[i6] = positionedGlyphs.getGlyphY(i6);
                    }
                } else {
                    int length2 = run.getBaseX().length;
                    for (int i10 = 0; i10 < length2; i10++) {
                        run.getTargetX()[i10] = positionedGlyphs.getGlyphX(i10);
                        run.getTargetY()[i10] = positionedGlyphs.getGlyphY(i10);
                    }
                }
                arrayList2.add(mm.n.f17980a);
            }
            arrayList.add(arrayList2);
        }
    }

    public final void draw(Canvas canvas) {
        k.m(canvas, "canvas");
        lerp(this.basePaint, this.targetPaint, this.progress, this.tmpPaint);
        int i6 = 0;
        for (Object obj : this.lines) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                a.k0();
                throw null;
            }
            for (Run run : ((Line) obj).getRuns()) {
                canvas.save();
                try {
                    canvas.translate(TextInterpolatorKt.getDrawOrigin(getLayout(), i6), getLayout().getLineBaseline(i6));
                    Iterator<T> it = run.getFontRuns().iterator();
                    while (it.hasNext()) {
                        drawFontRun(canvas, run, (FontRun) it.next(), i6, this.tmpPaint);
                    }
                    canvas.restore();
                } catch (Throwable th2) {
                    canvas.restore();
                    throw th2;
                }
            }
            i6 = i10;
        }
    }

    public final TextPaint getBasePaint() {
        return this.basePaint;
    }

    public final e getGlyphFilter() {
        return this.glyphFilter;
    }

    public final Layout getLayout() {
        return this.layout;
    }

    public final float getProgress() {
        return this.progress;
    }

    public final String getShapedText() {
        return this.shapedText;
    }

    public final TextPaint getTargetPaint() {
        return this.targetPaint;
    }

    public final TypefaceVariantCache getTypefaceCache() {
        return this.typefaceCache;
    }

    public final void onBasePaintModified() {
        updatePositionsAndFonts(shapeText(getLayout(), this.basePaint), true);
    }

    public final void onTargetPaintModified() {
        updatePositionsAndFonts(shapeText(getLayout(), this.targetPaint), false);
    }

    public final void rebase() {
        float f10 = this.progress;
        if (f10 == 0.0f) {
            return;
        }
        if (f10 == 1.0f) {
            this.basePaint.set(this.targetPaint);
        } else {
            lerp(this.basePaint, this.targetPaint, f10, this.tmpPaint);
            this.basePaint.set(this.tmpPaint);
        }
        Iterator<T> it = this.lines.iterator();
        while (it.hasNext()) {
            for (Run run : ((Line) it.next()).getRuns()) {
                int length = run.getBaseX().length;
                for (int i6 = 0; i6 < length; i6++) {
                    run.getBaseX()[i6] = MathUtils.lerp(run.getBaseX()[i6], run.getTargetX()[i6], this.progress);
                    run.getBaseY()[i6] = MathUtils.lerp(run.getBaseY()[i6], run.getTargetY()[i6], this.progress);
                }
                for (FontRun fontRun : run.getFontRuns()) {
                    fontRun.setBaseFont(this.fontInterpolator.lerp(fontRun.getBaseFont(), fontRun.getTargetFont(), this.progress));
                    this.basePaint.setTypeface(this.typefaceCache.getTypefaceForVariant(FontVariationAxis.toFontVariationSettings(fontRun.getBaseFont().getAxes())));
                }
            }
        }
        this.progress = 0.0f;
    }

    public final void setGlyphFilter(e eVar) {
        this.glyphFilter = eVar;
    }

    public final void setLayout(Layout layout) {
        k.m(layout, "value");
        this.layout = layout;
        shapeText(layout);
    }

    public final void setProgress(float f10) {
        this.progress = f10;
    }

    public final void setTypefaceCache(TypefaceVariantCache typefaceVariantCache) {
        k.m(typefaceVariantCache, "<set-?>");
        this.typefaceCache = typefaceVariantCache;
    }

    public /* synthetic */ TextInterpolator(Layout layout, TypefaceVariantCache typefaceVariantCache, Integer num, int i6, f fVar) {
        this(layout, typefaceVariantCache, (i6 & 4) != 0 ? null : num);
    }

    private final List<List<PositionedGlyphs>> shapeText(Layout layout, TextPaint textPaint) {
        StringBuilder sb2 = new StringBuilder();
        ArrayList arrayList = new ArrayList();
        int lineCount = layout.getLineCount();
        for (int i6 = 0; i6 < lineCount; i6++) {
            int lineStart = layout.getLineStart(i6);
            int lineEnd = layout.getLineEnd(i6);
            int i10 = lineEnd - lineStart;
            int i11 = (lineStart + i10) - 1;
            if (i11 > lineStart && i11 < layout.getText().length() && layout.getText().charAt(i11) == '\n') {
                i10--;
            }
            final ArrayList arrayList2 = new ArrayList();
            TextShaper.shapeText(layout.getText(), lineStart, i10, layout.getTextDirectionHeuristic(), textPaint, new TextShaper.GlyphsConsumer() { // from class: com.android.systemui.animation.TextInterpolator.shapeText.3
                @Override // android.text.TextShaper.GlyphsConsumer
                public final void accept(int i12, int i13, PositionedGlyphs positionedGlyphs, TextPaint textPaint2) {
                    List<PositionedGlyphs> list = arrayList2;
                    k.l(positionedGlyphs, "glyphs");
                    list.add(positionedGlyphs);
                }
            });
            arrayList.add(arrayList2);
            if (i6 > 0) {
                sb2.append(ParserConstants.NEW_LINE);
            }
            CharSequence text = layout.getText();
            k.l(text, "layout.text");
            sb2.append(text.subSequence(lineStart, lineEnd).toString());
        }
        String string = sb2.toString();
        k.l(string, "text.toString()");
        this.shapedText = string;
        return arrayList;
    }
}
