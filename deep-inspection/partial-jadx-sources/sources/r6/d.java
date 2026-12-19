package r6;

import android.animation.TimeInterpolator;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.animation.LinearInterpolator;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.WeakHashMap;
import y0.k0;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class d {
    public Typeface A;
    public t6.b B;
    public t6.b C;
    public CharSequence E;
    public CharSequence F;
    public boolean G;
    public Bitmap I;
    public float J;
    public float K;
    public float L;
    public float M;
    public float N;
    public int O;
    public int[] P;
    public boolean Q;
    public final TextPaint R;
    public final TextPaint S;
    public TimeInterpolator T;
    public TimeInterpolator U;
    public float V;
    public float W;
    public float X;
    public ColorStateList Y;
    public float Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f21245a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public float f21246a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f21247b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public float f21248b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f21249c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public ColorStateList f21250c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f21251d;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public float f21252d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Rect f21253e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public float f21254e0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Rect f21255f;
    public float f0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final RectF f21256g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public StaticLayout f21257g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public float f21259h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public float f21261i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public float f21263j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public CharSequence f21265k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ColorStateList f21266l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ColorStateList f21268m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f21270n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f21272o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f21274p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f21275q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public float f21276r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public float f21277s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public float f21278t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public Typeface f21279u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public Typeface f21280v;
    public Typeface w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Typeface f21281x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Typeface f21282y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public Typeface f21283z;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f21258h = 16;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f21260i = 16;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f21262j = 15.0f;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f21264k = 15.0f;
    public TextUtils.TruncateAt D = TextUtils.TruncateAt.END;
    public boolean H = true;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public int f21267l0 = 1;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public float f21269m0 = 0.0f;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public float f21271n0 = 1.0f;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public int f21273o0 = 1;

    public d(View view) {
        this.f21245a = view;
        TextPaint textPaint = new TextPaint(129);
        this.R = textPaint;
        this.S = new TextPaint(textPaint);
        this.f21255f = new Rect();
        this.f21253e = new Rect();
        this.f21256g = new RectF();
        this.f21251d = 0.5f;
        h(view.getContext().getResources().getConfiguration());
    }

    public static int a(float f10, int i6, int i10) {
        float f11 = 1.0f - f10;
        return Color.argb(Math.round((Color.alpha(i10) * f10) + (Color.alpha(i6) * f11)), Math.round((Color.red(i10) * f10) + (Color.red(i6) * f11)), Math.round((Color.green(i10) * f10) + (Color.green(i6) * f11)), Math.round((Color.blue(i10) * f10) + (Color.blue(i6) * f11)));
    }

    public static float g(float f10, float f11, float f12, TimeInterpolator timeInterpolator) {
        if (timeInterpolator != null) {
            f12 = timeInterpolator.getInterpolation(f12);
        }
        LinearInterpolator linearInterpolator = e6.a.f9219a;
        return com.honeyspace.ui.common.parser.a.c(f11, f10, f12, f10);
    }

    public final boolean b(CharSequence charSequence) {
        WeakHashMap weakHashMap = y0.f25901a;
        boolean z2 = l0.d(this.f21245a) == 1;
        if (this.H) {
            return (z2 ? w0.j.f24620d : w0.j.f24619c).f(charSequence, charSequence.length());
        }
        return z2;
    }

    public final void c(float f10, boolean z2) {
        float f11;
        float f12;
        Typeface typeface;
        boolean z3;
        StaticLayout staticLayoutA;
        Layout.Alignment alignment;
        if (this.E == null) {
            return;
        }
        float fWidth = this.f21255f.width();
        float fWidth2 = this.f21253e.width();
        if (Math.abs(f10 - 1.0f) < 1.0E-5f) {
            f11 = this.f21264k;
            f12 = this.f21252d0;
            this.J = 1.0f;
            typeface = this.f21279u;
        } else {
            float f13 = this.f21262j;
            float f14 = this.f21254e0;
            Typeface typeface2 = this.f21281x;
            if (Math.abs(f10 - 0.0f) < 1.0E-5f) {
                this.J = 1.0f;
            } else {
                this.J = g(this.f21262j, this.f21264k, f10, this.U) / this.f21262j;
            }
            float f15 = this.f21264k / this.f21262j;
            fWidth = (!z2 && fWidth2 * f15 > fWidth) ? Math.min(fWidth / f15, fWidth2) : fWidth2;
            f11 = f13;
            f12 = f14;
            typeface = typeface2;
        }
        TextPaint textPaint = this.R;
        if (fWidth > 0.0f) {
            boolean z9 = this.K != f11;
            boolean z10 = this.f0 != f12;
            boolean z11 = this.A != typeface;
            StaticLayout staticLayout = this.f21257g0;
            boolean z12 = z9 || z10 || (staticLayout != null && (fWidth > ((float) staticLayout.getWidth()) ? 1 : (fWidth == ((float) staticLayout.getWidth()) ? 0 : -1)) != 0) || z11 || this.Q;
            this.K = f11;
            this.f0 = f12;
            this.A = typeface;
            this.Q = false;
            textPaint.setLinearText(this.J != 1.0f);
            z3 = z12;
        } else {
            z3 = false;
        }
        if (this.F == null || z3) {
            textPaint.setTextSize(this.K);
            textPaint.setTypeface(this.A);
            textPaint.setLetterSpacing(this.f0);
            boolean zB = b(this.E);
            this.G = zB;
            int i6 = this.f21267l0;
            if (!(i6 > 1 && (!zB || this.f21249c))) {
                i6 = 1;
            }
            try {
                if (i6 == 1) {
                    alignment = Layout.Alignment.ALIGN_NORMAL;
                } else {
                    int absoluteGravity = Gravity.getAbsoluteGravity(this.f21258h, zB ? 1 : 0) & 7;
                    if (absoluteGravity == 1) {
                        alignment = Layout.Alignment.ALIGN_CENTER;
                    } else if (absoluteGravity != 5) {
                        alignment = this.G ? Layout.Alignment.ALIGN_OPPOSITE : Layout.Alignment.ALIGN_NORMAL;
                    } else {
                        alignment = this.G ? Layout.Alignment.ALIGN_NORMAL : Layout.Alignment.ALIGN_OPPOSITE;
                    }
                }
                k kVar = new k(this.E, textPaint, (int) fWidth);
                kVar.f21305l = this.D;
                kVar.f21304k = zB;
                kVar.f21298e = alignment;
                kVar.f21303j = false;
                kVar.f21299f = i6;
                float f16 = this.f21269m0;
                float f17 = this.f21271n0;
                kVar.f21300g = f16;
                kVar.f21301h = f17;
                kVar.f21302i = this.f21273o0;
                staticLayoutA = kVar.a();
            } catch (j e3) {
                Log.e("CollapsingTextHelper", e3.getCause().getMessage(), e3);
                staticLayoutA = null;
            }
            staticLayoutA.getClass();
            this.f21257g0 = staticLayoutA;
            this.F = staticLayoutA.getText();
        }
    }

    public final void d(Canvas canvas) {
        int iSave = canvas.save();
        if (this.F != null) {
            RectF rectF = this.f21256g;
            if (rectF.width() <= 0.0f || rectF.height() <= 0.0f) {
                return;
            }
            TextPaint textPaint = this.R;
            textPaint.setTextSize(this.K);
            float f10 = this.f21277s;
            float f11 = this.f21278t;
            float f12 = this.J;
            if (f12 != 1.0f && !this.f21249c) {
                canvas.scale(f12, f12, f10, f11);
            }
            boolean z2 = true;
            if (this.f21267l0 <= 1 || (this.G && !this.f21249c)) {
                z2 = false;
            }
            if (!z2 || (this.f21249c && this.f21247b <= this.f21251d)) {
                canvas.translate(f10, f11);
                this.f21257g0.draw(canvas);
            } else {
                float lineStart = this.f21277s - this.f21257g0.getLineStart(0);
                int alpha = textPaint.getAlpha();
                canvas.translate(lineStart, f11);
                float f13 = alpha;
                textPaint.setAlpha((int) (this.f21263j0 * f13));
                float f14 = this.L;
                float f15 = this.M;
                float f16 = this.N;
                int i6 = this.O;
                textPaint.setShadowLayer(f14, f15, f16, r0.a.j(i6, (Color.alpha(i6) * textPaint.getAlpha()) / ScoverState.TYPE_NFC_SMART_COVER));
                this.f21257g0.draw(canvas);
                textPaint.setAlpha((int) (this.f21261i0 * f13));
                float f17 = this.L;
                float f18 = this.M;
                float f19 = this.N;
                int i10 = this.O;
                textPaint.setShadowLayer(f17, f18, f19, r0.a.j(i10, (Color.alpha(i10) * textPaint.getAlpha()) / ScoverState.TYPE_NFC_SMART_COVER));
                int lineBaseline = this.f21257g0.getLineBaseline(0);
                CharSequence charSequence = this.f21265k0;
                float f20 = lineBaseline;
                canvas.drawText(charSequence, 0, charSequence.length(), 0.0f, f20, textPaint);
                textPaint.setShadowLayer(this.L, this.M, this.N, this.O);
                if (!this.f21249c) {
                    String strTrim = this.f21265k0.toString().trim();
                    if (strTrim.endsWith("…")) {
                        strTrim = strTrim.substring(0, strTrim.length() - 1);
                    }
                    String str = strTrim;
                    textPaint.setAlpha(alpha);
                    canvas.drawText(str, 0, Math.min(this.f21257g0.getLineEnd(0), str.length()), 0.0f, f20, (Paint) textPaint);
                }
            }
            canvas.restoreToCount(iSave);
        }
    }

    public final float e() {
        TextPaint textPaint = this.S;
        textPaint.setTextSize(this.f21264k);
        textPaint.setTypeface(this.f21279u);
        textPaint.setLetterSpacing(this.f21252d0);
        return -textPaint.ascent();
    }

    public final int f(ColorStateList colorStateList) {
        if (colorStateList == null) {
            return 0;
        }
        int[] iArr = this.P;
        return iArr != null ? colorStateList.getColorForState(iArr, 0) : colorStateList.getDefaultColor();
    }

    public final void h(Configuration configuration) {
        Typeface typeface = this.w;
        if (typeface != null) {
            this.f21280v = t5.f.x(configuration, typeface);
        }
        Typeface typeface2 = this.f21283z;
        if (typeface2 != null) {
            this.f21282y = t5.f.x(configuration, typeface2);
        }
        Typeface typeface3 = this.f21280v;
        if (typeface3 == null) {
            typeface3 = this.w;
        }
        this.f21279u = typeface3;
        Typeface typeface4 = this.f21282y;
        if (typeface4 == null) {
            typeface4 = this.f21283z;
        }
        this.f21281x = typeface4;
        i(true);
    }

    public final void i(boolean z2) {
        float fMeasureText;
        float f10;
        StaticLayout staticLayout;
        View view = this.f21245a;
        if ((view.getHeight() <= 0 || view.getWidth() <= 0) && !z2) {
            return;
        }
        c(1.0f, z2);
        CharSequence charSequence = this.F;
        TextPaint textPaint = this.R;
        if (charSequence != null && (staticLayout = this.f21257g0) != null) {
            this.f21265k0 = TextUtils.ellipsize(charSequence, textPaint, staticLayout.getWidth(), this.D);
        }
        CharSequence charSequence2 = this.f21265k0;
        if (charSequence2 != null) {
            this.f21259h0 = textPaint.measureText(charSequence2, 0, charSequence2.length());
        } else {
            this.f21259h0 = 0.0f;
        }
        int absoluteGravity = Gravity.getAbsoluteGravity(this.f21260i, this.G ? 1 : 0);
        int i6 = absoluteGravity & 112;
        Rect rect = this.f21255f;
        if (i6 == 48) {
            this.f21274p = rect.top;
        } else if (i6 != 80) {
            this.f21274p = rect.centerY() - ((textPaint.descent() - textPaint.ascent()) / 2.0f);
        } else {
            this.f21274p = textPaint.ascent() + rect.bottom;
        }
        int i10 = absoluteGravity & 8388615;
        if (i10 == 1) {
            this.f21276r = rect.centerX() - (this.f21259h0 / 2.0f);
        } else if (i10 != 5) {
            this.f21276r = rect.left;
        } else {
            this.f21276r = rect.right - this.f21259h0;
        }
        c(0.0f, z2);
        StaticLayout staticLayout2 = this.f21257g0;
        float height = staticLayout2 != null ? staticLayout2.getHeight() : 0.0f;
        StaticLayout staticLayout3 = this.f21257g0;
        if (staticLayout3 == null || this.f21267l0 <= 1) {
            CharSequence charSequence3 = this.F;
            fMeasureText = charSequence3 != null ? textPaint.measureText(charSequence3, 0, charSequence3.length()) : 0.0f;
        } else {
            fMeasureText = staticLayout3.getWidth();
        }
        StaticLayout staticLayout4 = this.f21257g0;
        this.f21270n = staticLayout4 != null ? staticLayout4.getLineCount() : 0;
        int absoluteGravity2 = Gravity.getAbsoluteGravity(this.f21258h, this.G ? 1 : 0);
        int i11 = absoluteGravity2 & 112;
        Rect rect2 = this.f21253e;
        if (i11 == 48) {
            this.f21272o = rect2.top;
        } else if (i11 != 80) {
            this.f21272o = rect2.centerY() - (height / 2.0f);
        } else {
            this.f21272o = textPaint.descent() + (rect2.bottom - height);
        }
        int i12 = absoluteGravity2 & 8388615;
        if (i12 == 1) {
            this.f21275q = rect2.centerX() - (fMeasureText / 2.0f);
        } else if (i12 != 5) {
            this.f21275q = rect2.left;
        } else {
            this.f21275q = rect2.right - fMeasureText;
        }
        Bitmap bitmap = this.I;
        if (bitmap != null) {
            bitmap.recycle();
            this.I = null;
        }
        q(this.f21247b);
        float f11 = this.f21247b;
        boolean z3 = this.f21249c;
        RectF rectF = this.f21256g;
        float f12 = this.f21251d;
        if (z3) {
            if (f11 < f12) {
                rect = rect2;
            }
            rectF.set(rect);
        } else {
            rectF.left = g(rect2.left, rect.left, f11, this.T);
            rectF.top = g(this.f21272o, this.f21274p, f11, this.T);
            rectF.right = g(rect2.right, rect.right, f11, this.T);
            rectF.bottom = g(rect2.bottom, rect.bottom, f11, this.T);
        }
        if (!this.f21249c) {
            this.f21277s = g(this.f21275q, this.f21276r, f11, this.T);
            this.f21278t = g(this.f21272o, this.f21274p, f11, this.T);
            q(f11);
            f10 = f11;
        } else if (f11 < f12) {
            this.f21277s = this.f21275q;
            this.f21278t = this.f21272o;
            q(0.0f);
            f10 = 0.0f;
        } else {
            this.f21277s = this.f21276r;
            this.f21278t = this.f21274p - Math.max(0, 0);
            q(1.0f);
            f10 = 1.0f;
        }
        o1.b bVar = e6.a.f9220b;
        this.f21261i0 = 1.0f - g(0.0f, 1.0f, 1.0f - f11, bVar);
        WeakHashMap weakHashMap = y0.f25901a;
        k0.k(view);
        this.f21263j0 = g(1.0f, 0.0f, f11, bVar);
        k0.k(view);
        ColorStateList colorStateList = this.f21268m;
        ColorStateList colorStateList2 = this.f21266l;
        if (colorStateList != colorStateList2) {
            textPaint.setColor(a(f10, f(colorStateList2), f(this.f21268m)));
        } else {
            textPaint.setColor(f(colorStateList));
        }
        float f13 = this.f21252d0;
        float f14 = this.f21254e0;
        if (f13 != f14) {
            textPaint.setLetterSpacing(g(f14, f13, f11, bVar));
        } else {
            textPaint.setLetterSpacing(f13);
        }
        this.L = g(this.Z, this.V, f11, null);
        this.M = g(this.f21246a0, this.W, f11, null);
        this.N = g(this.f21248b0, this.X, f11, null);
        int iA = a(f11, f(this.f21250c0), f(this.Y));
        this.O = iA;
        textPaint.setShadowLayer(this.L, this.M, this.N, iA);
        if (this.f21249c) {
            textPaint.setAlpha((int) ((f11 <= f12 ? e6.a.a(1.0f, 0.0f, 0.0f, f12, f11) : e6.a.a(0.0f, 1.0f, f12, 1.0f, f11)) * textPaint.getAlpha()));
        }
        k0.k(view);
    }

    public final void j(int i6) {
        View view = this.f21245a;
        t6.e eVar = new t6.e(view.getContext(), i6);
        ColorStateList colorStateList = eVar.f22795j;
        if (colorStateList != null) {
            this.f21268m = colorStateList;
        }
        float f10 = eVar.f22796k;
        if (f10 != 0.0f) {
            this.f21264k = f10;
        }
        ColorStateList colorStateList2 = eVar.f22786a;
        if (colorStateList2 != null) {
            this.Y = colorStateList2;
        }
        this.W = eVar.f22790e;
        this.X = eVar.f22791f;
        this.V = eVar.f22792g;
        this.f21252d0 = eVar.f22794i;
        t6.b bVar = this.C;
        if (bVar != null) {
            bVar.f22779n = true;
        }
        j4.c cVar = new j4.c(29, this);
        eVar.a();
        this.C = new t6.b(cVar, eVar.f22799n);
        eVar.c(view.getContext(), this.C);
        i(false);
    }

    public final void k(ColorStateList colorStateList) {
        if (this.f21268m != colorStateList) {
            this.f21268m = colorStateList;
            i(false);
        }
    }

    public final void l(int i6) {
        if (this.f21260i != i6) {
            this.f21260i = i6;
            i(false);
        }
    }

    public final boolean m(Typeface typeface) {
        t6.b bVar = this.C;
        if (bVar != null) {
            bVar.f22779n = true;
        }
        if (this.w == typeface) {
            return false;
        }
        this.w = typeface;
        Typeface typefaceX = t5.f.x(this.f21245a.getContext().getResources().getConfiguration(), typeface);
        this.f21280v = typefaceX;
        if (typefaceX == null) {
            typefaceX = this.w;
        }
        this.f21279u = typefaceX;
        return true;
    }

    public final void n(int i6) {
        View view = this.f21245a;
        t6.e eVar = new t6.e(view.getContext(), i6);
        ColorStateList colorStateList = eVar.f22795j;
        if (colorStateList != null) {
            this.f21266l = colorStateList;
        }
        float f10 = eVar.f22796k;
        if (f10 != 0.0f) {
            this.f21262j = f10;
        }
        ColorStateList colorStateList2 = eVar.f22786a;
        if (colorStateList2 != null) {
            this.f21250c0 = colorStateList2;
        }
        this.f21246a0 = eVar.f22790e;
        this.f21248b0 = eVar.f22791f;
        this.Z = eVar.f22792g;
        this.f21254e0 = eVar.f22794i;
        t6.b bVar = this.B;
        if (bVar != null) {
            bVar.f22779n = true;
        }
        c cVar = new c(0, this);
        eVar.a();
        this.B = new t6.b(cVar, eVar.f22799n);
        eVar.c(view.getContext(), this.B);
        i(false);
    }

    public final boolean o(Typeface typeface) {
        t6.b bVar = this.B;
        if (bVar != null) {
            bVar.f22779n = true;
        }
        if (this.f21283z == typeface) {
            return false;
        }
        this.f21283z = typeface;
        Typeface typefaceX = t5.f.x(this.f21245a.getContext().getResources().getConfiguration(), typeface);
        this.f21282y = typefaceX;
        if (typefaceX == null) {
            typefaceX = this.f21283z;
        }
        this.f21281x = typefaceX;
        return true;
    }

    public final void p(float f10) {
        float f11;
        float fJ = k9.c.j(f10, 0.0f, 1.0f);
        if (fJ != this.f21247b) {
            this.f21247b = fJ;
            boolean z2 = this.f21249c;
            RectF rectF = this.f21256g;
            float f12 = this.f21251d;
            Rect rect = this.f21255f;
            Rect rect2 = this.f21253e;
            if (z2) {
                if (fJ < f12) {
                    rect = rect2;
                }
                rectF.set(rect);
            } else {
                rectF.left = g(rect2.left, rect.left, fJ, this.T);
                rectF.top = g(this.f21272o, this.f21274p, fJ, this.T);
                rectF.right = g(rect2.right, rect.right, fJ, this.T);
                rectF.bottom = g(rect2.bottom, rect.bottom, fJ, this.T);
            }
            if (!this.f21249c) {
                this.f21277s = g(this.f21275q, this.f21276r, fJ, this.T);
                this.f21278t = g(this.f21272o, this.f21274p, fJ, this.T);
                q(fJ);
                f11 = fJ;
            } else if (fJ < f12) {
                this.f21277s = this.f21275q;
                this.f21278t = this.f21272o;
                q(0.0f);
                f11 = 0.0f;
            } else {
                this.f21277s = this.f21276r;
                this.f21278t = this.f21274p - Math.max(0, 0);
                q(1.0f);
                f11 = 1.0f;
            }
            o1.b bVar = e6.a.f9220b;
            this.f21261i0 = 1.0f - g(0.0f, 1.0f, 1.0f - fJ, bVar);
            WeakHashMap weakHashMap = y0.f25901a;
            View view = this.f21245a;
            k0.k(view);
            this.f21263j0 = g(1.0f, 0.0f, fJ, bVar);
            k0.k(view);
            ColorStateList colorStateList = this.f21268m;
            ColorStateList colorStateList2 = this.f21266l;
            TextPaint textPaint = this.R;
            if (colorStateList != colorStateList2) {
                textPaint.setColor(a(f11, f(colorStateList2), f(this.f21268m)));
            } else {
                textPaint.setColor(f(colorStateList));
            }
            float f13 = this.f21252d0;
            float f14 = this.f21254e0;
            if (f13 != f14) {
                textPaint.setLetterSpacing(g(f14, f13, fJ, bVar));
            } else {
                textPaint.setLetterSpacing(f13);
            }
            this.L = g(this.Z, this.V, fJ, null);
            this.M = g(this.f21246a0, this.W, fJ, null);
            this.N = g(this.f21248b0, this.X, fJ, null);
            int iA = a(fJ, f(this.f21250c0), f(this.Y));
            this.O = iA;
            textPaint.setShadowLayer(this.L, this.M, this.N, iA);
            if (this.f21249c) {
                textPaint.setAlpha((int) ((fJ <= f12 ? e6.a.a(1.0f, 0.0f, 0.0f, f12, fJ) : e6.a.a(0.0f, 1.0f, f12, 1.0f, fJ)) * textPaint.getAlpha()));
            }
            k0.k(view);
        }
    }

    public final void q(float f10) {
        c(f10, false);
        WeakHashMap weakHashMap = y0.f25901a;
        k0.k(this.f21245a);
    }

    public final boolean r(int[] iArr) {
        ColorStateList colorStateList;
        this.P = iArr;
        ColorStateList colorStateList2 = this.f21268m;
        if (!((colorStateList2 != null && colorStateList2.isStateful()) || ((colorStateList = this.f21266l) != null && colorStateList.isStateful()))) {
            return false;
        }
        i(false);
        return true;
    }
}
