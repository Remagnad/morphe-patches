package w0;

import android.text.PrecomputedText;
import android.text.TextDirectionHeuristic;
import android.text.TextPaint;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextPaint f24610a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TextDirectionHeuristic f24611b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f24612c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f24613d;

    public e(PrecomputedText.Params params) {
        this.f24610a = params.getTextPaint();
        this.f24611b = params.getTextDirection();
        this.f24612c = params.getBreakStrategy();
        this.f24613d = params.getHyphenationFrequency();
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0012  */
    public final boolean equals(Object obj) {
        boolean z2;
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        if (this.f24612c == eVar.f24612c && this.f24613d == eVar.f24613d) {
            TextPaint textPaint = this.f24610a;
            float textSize = textPaint.getTextSize();
            TextPaint textPaint2 = eVar.f24610a;
            if (textSize == textPaint2.getTextSize() && textPaint.getTextScaleX() == textPaint2.getTextScaleX() && textPaint.getTextSkewX() == textPaint2.getTextSkewX() && textPaint.getLetterSpacing() == textPaint2.getLetterSpacing() && TextUtils.equals(textPaint.getFontFeatureSettings(), textPaint2.getFontFeatureSettings()) && textPaint.getFlags() == textPaint2.getFlags() && textPaint.getTextLocales().equals(textPaint2.getTextLocales()) && (textPaint.getTypeface() != null ? textPaint.getTypeface().equals(textPaint2.getTypeface()) : textPaint2.getTypeface() == null)) {
                z2 = true;
            } else {
                z2 = false;
            }
        } else {
            z2 = false;
        }
        return z2 && this.f24611b == eVar.f24611b;
    }

    public final int hashCode() {
        TextPaint textPaint = this.f24610a;
        return x0.c.b(Float.valueOf(textPaint.getTextSize()), Float.valueOf(textPaint.getTextScaleX()), Float.valueOf(textPaint.getTextSkewX()), Float.valueOf(textPaint.getLetterSpacing()), Integer.valueOf(textPaint.getFlags()), textPaint.getTextLocales(), textPaint.getTypeface(), Boolean.valueOf(textPaint.isElegantTextHeight()), this.f24611b, Integer.valueOf(this.f24612c), Integer.valueOf(this.f24613d));
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("{");
        StringBuilder sb3 = new StringBuilder("textSize=");
        TextPaint textPaint = this.f24610a;
        sb3.append(textPaint.getTextSize());
        sb2.append(sb3.toString());
        sb2.append(", textScaleX=" + textPaint.getTextScaleX());
        sb2.append(", textSkewX=" + textPaint.getTextSkewX());
        sb2.append(", letterSpacing=" + textPaint.getLetterSpacing());
        sb2.append(", elegantTextHeight=" + textPaint.isElegantTextHeight());
        sb2.append(", textLocale=" + textPaint.getTextLocales());
        sb2.append(", typeface=" + textPaint.getTypeface());
        sb2.append(", variationSettings=" + textPaint.getFontVariationSettings());
        sb2.append(", textDir=" + this.f24611b);
        sb2.append(", breakStrategy=" + this.f24612c);
        sb2.append(", hyphenationFrequency=" + this.f24613d);
        sb2.append("}");
        return sb2.toString();
    }
}
