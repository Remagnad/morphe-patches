package r6;

import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextDirectionHeuristics;
import android.text.TextPaint;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public CharSequence f21294a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TextPaint f21295b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f21296c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f21297d;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f21304k;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Layout.Alignment f21298e = Layout.Alignment.ALIGN_NORMAL;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f21299f = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f21300g = 0.0f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f21301h = 1.0f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f21302i = 1;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f21303j = true;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public TextUtils.TruncateAt f21305l = null;

    public k(CharSequence charSequence, TextPaint textPaint, int i6) {
        this.f21294a = charSequence;
        this.f21295b = textPaint;
        this.f21296c = i6;
        this.f21297d = charSequence.length();
    }

    public final StaticLayout a() {
        if (this.f21294a == null) {
            this.f21294a = "";
        }
        int iMax = Math.max(0, this.f21296c);
        CharSequence charSequenceEllipsize = this.f21294a;
        int i6 = this.f21299f;
        TextPaint textPaint = this.f21295b;
        if (i6 == 1) {
            charSequenceEllipsize = TextUtils.ellipsize(charSequenceEllipsize, textPaint, iMax, this.f21305l);
        }
        int iMin = Math.min(charSequenceEllipsize.length(), this.f21297d);
        this.f21297d = iMin;
        if (this.f21304k && this.f21299f == 1) {
            this.f21298e = Layout.Alignment.ALIGN_OPPOSITE;
        }
        StaticLayout.Builder builderObtain = StaticLayout.Builder.obtain(charSequenceEllipsize, 0, iMin, textPaint, iMax);
        builderObtain.setAlignment(this.f21298e);
        builderObtain.setIncludePad(this.f21303j);
        builderObtain.setTextDirection(this.f21304k ? TextDirectionHeuristics.RTL : TextDirectionHeuristics.LTR);
        TextUtils.TruncateAt truncateAt = this.f21305l;
        if (truncateAt != null) {
            builderObtain.setEllipsize(truncateAt);
        }
        builderObtain.setMaxLines(this.f21299f);
        float f10 = this.f21300g;
        if (f10 != 0.0f || this.f21301h != 1.0f) {
            builderObtain.setLineSpacing(f10, this.f21301h);
        }
        if (this.f21299f > 1) {
            builderObtain.setHyphenationFrequency(this.f21302i);
        }
        return builderObtain.build();
    }
}
