package t6;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Typeface;
import android.text.TextPaint;
import android.util.Log;
import android.util.TypedValue;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import q0.p;
import t5.f;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ColorStateList f22786a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f22787b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f22788c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f22789d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f22790e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f22791f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f22792g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f22793h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f22794i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ColorStateList f22795j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f22796k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f22797l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f22798m = false;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Typeface f22799n;

    public e(Context context, int i6) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i6, d.a.f8229z);
        this.f22796k = typedArrayObtainStyledAttributes.getDimension(0, 0.0f);
        this.f22795j = k9.a.E(context, typedArrayObtainStyledAttributes, 3);
        k9.a.E(context, typedArrayObtainStyledAttributes, 4);
        k9.a.E(context, typedArrayObtainStyledAttributes, 5);
        this.f22788c = typedArrayObtainStyledAttributes.getInt(2, 0);
        this.f22789d = typedArrayObtainStyledAttributes.getInt(1, 1);
        int i10 = typedArrayObtainStyledAttributes.hasValue(12) ? 12 : 10;
        this.f22797l = typedArrayObtainStyledAttributes.getResourceId(i10, 0);
        this.f22787b = typedArrayObtainStyledAttributes.getString(i10);
        typedArrayObtainStyledAttributes.getBoolean(14, false);
        this.f22786a = k9.a.E(context, typedArrayObtainStyledAttributes, 6);
        this.f22790e = typedArrayObtainStyledAttributes.getFloat(7, 0.0f);
        this.f22791f = typedArrayObtainStyledAttributes.getFloat(8, 0.0f);
        this.f22792g = typedArrayObtainStyledAttributes.getFloat(9, 0.0f);
        typedArrayObtainStyledAttributes.recycle();
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(i6, d6.a.f8357x);
        this.f22793h = typedArrayObtainStyledAttributes2.hasValue(0);
        this.f22794i = typedArrayObtainStyledAttributes2.getFloat(0, 0.0f);
        typedArrayObtainStyledAttributes2.recycle();
    }

    public final void a() {
        String str;
        Typeface typeface = this.f22799n;
        int i6 = this.f22788c;
        if (typeface == null && (str = this.f22787b) != null) {
            this.f22799n = Typeface.create(str, i6);
        }
        if (this.f22799n == null) {
            int i10 = this.f22789d;
            if (i10 == 1) {
                this.f22799n = Typeface.SANS_SERIF;
            } else if (i10 == 2) {
                this.f22799n = Typeface.SERIF;
            } else if (i10 != 3) {
                this.f22799n = Typeface.DEFAULT;
            } else {
                this.f22799n = Typeface.MONOSPACE;
            }
            this.f22799n = Typeface.create(this.f22799n, i6);
        }
    }

    public final Typeface b(Context context) {
        if (this.f22798m) {
            return this.f22799n;
        }
        if (!context.isRestricted()) {
            try {
                Typeface typefaceB = p.b(context, this.f22797l);
                this.f22799n = typefaceB;
                if (typefaceB != null) {
                    this.f22799n = Typeface.create(typefaceB, this.f22788c);
                }
            } catch (Resources.NotFoundException | UnsupportedOperationException unused) {
            } catch (Exception e3) {
                Log.d("TextAppearance", "Error loading font " + this.f22787b, e3);
            }
        }
        a();
        this.f22798m = true;
        return this.f22799n;
    }

    public final void c(Context context, s sVar) {
        if (d(context)) {
            b(context);
        } else {
            a();
        }
        int i6 = this.f22797l;
        if (i6 == 0) {
            this.f22798m = true;
        }
        if (this.f22798m) {
            sVar.U(this.f22799n, true);
            return;
        }
        try {
            c cVar = new c(this, sVar);
            ThreadLocal threadLocal = p.f20480a;
            if (context.isRestricted()) {
                cVar.g(-4);
            } else {
                p.c(context, i6, new TypedValue(), 0, cVar, false, false);
            }
        } catch (Resources.NotFoundException unused) {
            this.f22798m = true;
            sVar.T(1);
        } catch (Exception e3) {
            Log.d("TextAppearance", "Error loading font " + this.f22787b, e3);
            this.f22798m = true;
            sVar.T(-3);
        }
    }

    /* JADX WARN: Code duplicated, block: B:8:0x001c  */
    public final boolean d(Context context) {
        Typeface typefaceC;
        int i6 = this.f22797l;
        if (i6 != 0) {
            ThreadLocal threadLocal = p.f20480a;
            if (context.isRestricted()) {
                typefaceC = null;
            } else {
                typefaceC = p.c(context, i6, new TypedValue(), 0, null, false, true);
            }
        } else {
            typefaceC = null;
        }
        return typefaceC != null;
    }

    public final void e(Context context, TextPaint textPaint, s sVar) {
        f(context, textPaint, sVar);
        ColorStateList colorStateList = this.f22795j;
        textPaint.setColor(colorStateList != null ? colorStateList.getColorForState(textPaint.drawableState, colorStateList.getDefaultColor()) : TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR);
        ColorStateList colorStateList2 = this.f22786a;
        textPaint.setShadowLayer(this.f22792g, this.f22790e, this.f22791f, colorStateList2 != null ? colorStateList2.getColorForState(textPaint.drawableState, colorStateList2.getDefaultColor()) : 0);
    }

    public final void f(Context context, TextPaint textPaint, s sVar) {
        if (d(context)) {
            g(context, textPaint, b(context));
            return;
        }
        a();
        g(context, textPaint, this.f22799n);
        c(context, new d(this, context, textPaint, sVar));
    }

    public final void g(Context context, TextPaint textPaint, Typeface typeface) {
        Typeface typefaceX = f.x(context.getResources().getConfiguration(), typeface);
        if (typefaceX != null) {
            typeface = typefaceX;
        }
        textPaint.setTypeface(typeface);
        int i6 = (~typeface.getStyle()) & this.f22788c;
        textPaint.setFakeBoldText((i6 & 1) != 0);
        textPaint.setTextSkewX((i6 & 2) != 0 ? -0.25f : 0.0f);
        textPaint.setTextSize(this.f22796k);
        if (this.f22793h) {
            textPaint.setLetterSpacing(this.f22794i);
        }
    }
}
