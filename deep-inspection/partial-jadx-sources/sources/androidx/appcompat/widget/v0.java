package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.text.method.PasswordTransformationMethod;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class v0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextView f1321a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public j4 f1322b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public j4 f1323c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public j4 f1324d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j4 f1325e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public j4 f1326f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public j4 f1327g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public j4 f1328h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final b1 f1329i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f1330j = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f1331k = -1;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Typeface f1332l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f1333m;

    public v0(TextView textView) {
        this.f1321a = textView;
        this.f1329i = new b1(textView);
    }

    public static j4 c(Context context, v vVar, int i6) {
        synchronized (vVar) {
            vVar.f1320a.f(context, i6);
        }
        return null;
    }

    public final void a(Drawable drawable, j4 j4Var) {
        if (drawable == null || j4Var == null) {
            return;
        }
        v.d(drawable, j4Var, this.f1321a.getDrawableState());
    }

    public final void b() {
        j4 j4Var = this.f1322b;
        TextView textView = this.f1321a;
        if (j4Var != null || this.f1323c != null || this.f1324d != null || this.f1325e != null) {
            Drawable[] compoundDrawables = textView.getCompoundDrawables();
            a(compoundDrawables[0], this.f1322b);
            a(compoundDrawables[1], this.f1323c);
            a(compoundDrawables[2], this.f1324d);
            a(compoundDrawables[3], this.f1325e);
        }
        if (this.f1326f == null && this.f1327g == null) {
            return;
        }
        Drawable[] drawableArrA = r0.a(textView);
        a(drawableArrA[0], this.f1326f);
        a(drawableArrA[2], this.f1327g);
    }

    public final ColorStateList d() {
        j4 j4Var = this.f1328h;
        if (j4Var != null) {
            return (ColorStateList) j4Var.f1119c;
        }
        return null;
    }

    public final PorterDuff.Mode e() {
        j4 j4Var = this.f1328h;
        if (j4Var != null) {
            return (PorterDuff.Mode) j4Var.f1120d;
        }
        return null;
    }

    public final void f(AttributeSet attributeSet, int i6) {
        boolean zA;
        boolean z2;
        String strJ;
        String strJ2;
        int i10;
        Drawable drawableB;
        int i11;
        int i12;
        int i13;
        int resourceId;
        TextView textView = this.f1321a;
        Context context = textView.getContext();
        v vVarA = v.a();
        int[] iArr = d.a.f8212h;
        x2 x2VarM = x2.m(context, attributeSet, iArr, i6);
        Context context2 = textView.getContext();
        TypedArray typedArray = x2VarM.f1357b;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.v0.c(textView, context2, iArr, attributeSet, typedArray, i6, 0);
        int i14 = x2VarM.i(0, -1);
        if (x2VarM.l(3)) {
            c(context, vVarA, x2VarM.i(3, 0));
            this.f1322b = null;
        }
        if (x2VarM.l(1)) {
            c(context, vVarA, x2VarM.i(1, 0));
            this.f1323c = null;
        }
        if (x2VarM.l(4)) {
            c(context, vVarA, x2VarM.i(4, 0));
            this.f1324d = null;
        }
        if (x2VarM.l(2)) {
            c(context, vVarA, x2VarM.i(2, 0));
            this.f1325e = null;
        }
        if (x2VarM.l(5)) {
            c(context, vVarA, x2VarM.i(5, 0));
            this.f1326f = null;
        }
        if (x2VarM.l(6)) {
            c(context, vVarA, x2VarM.i(6, 0));
            this.f1327g = null;
        }
        x2VarM.n();
        boolean z3 = textView.getTransformationMethod() instanceof PasswordTransformationMethod;
        int[] iArr2 = d.a.f8229z;
        if (i14 != -1) {
            x2 x2Var = new x2(context, context.obtainStyledAttributes(i14, iArr2));
            if (z3 || !x2Var.l(14)) {
                zA = false;
                z2 = false;
            } else {
                zA = x2Var.a(14, false);
                z2 = true;
            }
            j(context, x2Var);
            strJ = x2Var.l(15) ? x2Var.j(15) : null;
            strJ2 = x2Var.l(13) ? x2Var.j(13) : null;
            x2Var.n();
        } else {
            zA = false;
            z2 = false;
            strJ = null;
            strJ2 = null;
        }
        x2 x2Var2 = new x2(context, context.obtainStyledAttributes(attributeSet, iArr2, i6, 0));
        if (!z3 && x2Var2.l(14)) {
            zA = x2Var2.a(14, false);
            z2 = true;
        }
        if (x2Var2.l(15)) {
            strJ = x2Var2.j(15);
        }
        if (x2Var2.l(13)) {
            strJ2 = x2Var2.j(13);
        }
        String str = strJ2;
        if (x2Var2.l(0) && x2Var2.d(0, -1) == 0) {
            textView.setTextSize(0, 0.0f);
        }
        j(context, x2Var2);
        x2Var2.n();
        if (!z3 && z2) {
            textView.setAllCaps(zA);
        }
        Typeface typeface = this.f1332l;
        if (typeface != null) {
            if (this.f1331k == -1) {
                textView.setTypeface(typeface, this.f1330j);
            } else {
                textView.setTypeface(typeface);
            }
        }
        if (str != null) {
            t0.d(textView, str);
        }
        if (strJ != null) {
            s0.b(textView, s0.a(strJ));
        }
        int[] iArr3 = d.a.f8213i;
        b1 b1Var = this.f1329i;
        Context context3 = b1Var.f975i;
        TypedArray typedArrayObtainStyledAttributes = context3.obtainStyledAttributes(attributeSet, iArr3, i6, 0);
        TextView textView2 = b1Var.f974h;
        y0.v0.c(textView2, textView2.getContext(), iArr3, attributeSet, typedArrayObtainStyledAttributes, i6, 0);
        if (typedArrayObtainStyledAttributes.hasValue(5)) {
            b1Var.f967a = typedArrayObtainStyledAttributes.getInt(5, 0);
        }
        float dimension = typedArrayObtainStyledAttributes.hasValue(4) ? typedArrayObtainStyledAttributes.getDimension(4, -1.0f) : -1.0f;
        float dimension2 = typedArrayObtainStyledAttributes.hasValue(2) ? typedArrayObtainStyledAttributes.getDimension(2, -1.0f) : -1.0f;
        float dimension3 = typedArrayObtainStyledAttributes.hasValue(1) ? typedArrayObtainStyledAttributes.getDimension(1, -1.0f) : -1.0f;
        if (typedArrayObtainStyledAttributes.hasValue(3) && (resourceId = typedArrayObtainStyledAttributes.getResourceId(3, 0)) > 0) {
            TypedArray typedArrayObtainTypedArray = typedArrayObtainStyledAttributes.getResources().obtainTypedArray(resourceId);
            int length = typedArrayObtainTypedArray.length();
            int[] iArr4 = new int[length];
            if (length > 0) {
                for (int i15 = 0; i15 < length; i15++) {
                    iArr4[i15] = typedArrayObtainTypedArray.getDimensionPixelSize(i15, -1);
                }
                b1Var.f972f = b1.a(iArr4);
                b1Var.c();
            }
            typedArrayObtainTypedArray.recycle();
        }
        typedArrayObtainStyledAttributes.recycle();
        if (!b1Var.d()) {
            b1Var.f967a = 0;
        } else if (b1Var.f967a == 1) {
            if (!b1Var.f973g) {
                DisplayMetrics displayMetrics = context3.getResources().getDisplayMetrics();
                if (dimension2 == -1.0f) {
                    i13 = 2;
                    dimension2 = TypedValue.applyDimension(2, 12.0f, displayMetrics);
                } else {
                    i13 = 2;
                }
                if (dimension3 == -1.0f) {
                    dimension3 = TypedValue.applyDimension(i13, 112.0f, displayMetrics);
                }
                if (dimension == -1.0f) {
                    dimension = 1.0f;
                }
                b1Var.e(dimension2, dimension3, dimension);
            }
            b1Var.b();
        }
        Method method = y4.f1383a;
        if (b1Var.f967a != 0) {
            int[] iArr5 = b1Var.f972f;
            if (iArr5.length > 0) {
                if (t0.a(textView) != -1.0f) {
                    t0.b(textView, Math.round(b1Var.f970d), Math.round(b1Var.f971e), Math.round(b1Var.f969c), 0);
                } else {
                    t0.c(textView, iArr5, 0);
                }
            }
        }
        x2 x2Var3 = new x2(context, context.obtainStyledAttributes(attributeSet, iArr3));
        int i16 = x2Var3.i(8, -1);
        if (i16 != -1) {
            drawableB = vVarA.b(context, i16);
            i10 = 13;
        } else {
            i10 = 13;
            drawableB = null;
        }
        int i17 = x2Var3.i(i10, -1);
        Drawable drawableB2 = i17 != -1 ? vVarA.b(context, i17) : null;
        int i18 = x2Var3.i(9, -1);
        Drawable drawableB3 = i18 != -1 ? vVarA.b(context, i18) : null;
        int i19 = x2Var3.i(6, -1);
        Drawable drawableB4 = i19 != -1 ? vVarA.b(context, i19) : null;
        int i20 = x2Var3.i(10, -1);
        Drawable drawableB5 = i20 != -1 ? vVarA.b(context, i20) : null;
        int i21 = x2Var3.i(7, -1);
        Drawable drawableB6 = i21 != -1 ? vVarA.b(context, i21) : null;
        if (drawableB5 != null || drawableB6 != null) {
            Drawable[] drawableArrA = r0.a(textView);
            if (drawableB5 == null) {
                drawableB5 = drawableArrA[0];
            }
            if (drawableB2 == null) {
                drawableB2 = drawableArrA[1];
            }
            if (drawableB6 == null) {
                drawableB6 = drawableArrA[2];
            }
            if (drawableB4 == null) {
                drawableB4 = drawableArrA[3];
            }
            r0.b(textView, drawableB5, drawableB2, drawableB6, drawableB4);
        } else if (drawableB != null || drawableB2 != null || drawableB3 != null || drawableB4 != null) {
            Drawable[] drawableArrA2 = r0.a(textView);
            Drawable drawable = drawableArrA2[0];
            if (drawable == null && drawableArrA2[2] == null) {
                Drawable[] compoundDrawables = textView.getCompoundDrawables();
                if (drawableB == null) {
                    drawableB = compoundDrawables[0];
                }
                if (drawableB2 == null) {
                    drawableB2 = compoundDrawables[1];
                }
                if (drawableB3 == null) {
                    drawableB3 = compoundDrawables[2];
                }
                if (drawableB4 == null) {
                    drawableB4 = compoundDrawables[3];
                }
                textView.setCompoundDrawablesWithIntrinsicBounds(drawableB, drawableB2, drawableB3, drawableB4);
            } else {
                if (drawableB2 == null) {
                    drawableB2 = drawableArrA2[1];
                }
                Drawable drawable2 = drawableArrA2[2];
                if (drawableB4 == null) {
                    drawableB4 = drawableArrA2[3];
                }
                r0.b(textView, drawable, drawableB2, drawable2, drawableB4);
            }
        }
        if (x2Var3.l(11)) {
            c1.r.f(textView, x2Var3.b(11));
        }
        if (x2Var3.l(12)) {
            i11 = -1;
            c1.r.g(textView, h1.b(x2Var3.h(12, -1), null));
        } else {
            i11 = -1;
        }
        int iD = x2Var3.d(15, i11);
        int iD2 = x2Var3.d(18, i11);
        int iD3 = x2Var3.d(19, i11);
        x2Var3.n();
        if (iD != i11) {
            k9.a.j(iD);
            c1.t.c(textView, iD);
        }
        if (iD2 != i11) {
            k9.a.j(iD2);
            Paint.FontMetricsInt fontMetricsInt = textView.getPaint().getFontMetricsInt();
            int i22 = c1.p.a(textView) ? fontMetricsInt.bottom : fontMetricsInt.descent;
            if (iD2 > Math.abs(i22)) {
                textView.setPadding(textView.getPaddingLeft(), textView.getPaddingTop(), textView.getPaddingRight(), iD2 - i22);
            }
            i12 = -1;
        } else {
            i12 = i11;
        }
        if (iD3 != i12) {
            k9.a.j(iD3);
            int fontMetricsInt2 = textView.getPaint().getFontMetricsInt(null);
            if (iD3 != fontMetricsInt2) {
                textView.setLineSpacing(iD3 - fontMetricsInt2, 1.0f);
            }
        }
    }

    public final void g(Context context, int i6) {
        String strJ;
        x2 x2Var = new x2(context, context.obtainStyledAttributes(i6, d.a.f8229z));
        boolean zL = x2Var.l(14);
        TextView textView = this.f1321a;
        if (zL) {
            textView.setAllCaps(x2Var.a(14, false));
        }
        if (x2Var.l(0) && x2Var.d(0, -1) == 0) {
            textView.setTextSize(0, 0.0f);
        }
        j(context, x2Var);
        if (x2Var.l(13) && (strJ = x2Var.j(13)) != null) {
            t0.d(textView, strJ);
        }
        x2Var.n();
        Typeface typeface = this.f1332l;
        if (typeface != null) {
            textView.setTypeface(typeface, this.f1330j);
        }
    }

    public final void h(ColorStateList colorStateList) {
        if (this.f1328h == null) {
            this.f1328h = new j4();
        }
        j4 j4Var = this.f1328h;
        j4Var.f1119c = colorStateList;
        j4Var.f1118b = colorStateList != null;
        this.f1322b = j4Var;
        this.f1323c = j4Var;
        this.f1324d = j4Var;
        this.f1325e = j4Var;
        this.f1326f = j4Var;
        this.f1327g = j4Var;
    }

    public final void i(PorterDuff.Mode mode) {
        if (this.f1328h == null) {
            this.f1328h = new j4();
        }
        j4 j4Var = this.f1328h;
        j4Var.f1120d = mode;
        j4Var.f1117a = mode != null;
        this.f1322b = j4Var;
        this.f1323c = j4Var;
        this.f1324d = j4Var;
        this.f1325e = j4Var;
        this.f1326f = j4Var;
        this.f1327g = j4Var;
    }

    public final void j(Context context, x2 x2Var) {
        String strJ;
        this.f1330j = x2Var.h(2, this.f1330j);
        int iH = x2Var.h(11, -1);
        this.f1331k = iH;
        if (iH != -1) {
            this.f1330j = (this.f1330j & 2) | 0;
        }
        if (!x2Var.l(10) && !x2Var.l(12)) {
            if (x2Var.l(1)) {
                this.f1333m = false;
                int iH2 = x2Var.h(1, 1);
                if (iH2 == 1) {
                    this.f1332l = Typeface.SANS_SERIF;
                    return;
                } else if (iH2 == 2) {
                    this.f1332l = Typeface.SERIF;
                    return;
                } else {
                    if (iH2 != 3) {
                        return;
                    }
                    this.f1332l = Typeface.MONOSPACE;
                    return;
                }
            }
            return;
        }
        this.f1332l = null;
        int i6 = x2Var.l(12) ? 12 : 10;
        int i10 = this.f1331k;
        int i11 = this.f1330j;
        if (!context.isRestricted()) {
            try {
                Typeface typefaceG = x2Var.g(i6, this.f1330j, new p0(this, i10, i11, new WeakReference(this.f1321a)));
                if (typefaceG != null) {
                    if (this.f1331k != -1) {
                        this.f1332l = u0.a(Typeface.create(typefaceG, 0), this.f1331k, (this.f1330j & 2) != 0);
                    } else {
                        this.f1332l = typefaceG;
                    }
                }
                this.f1333m = this.f1332l == null;
            } catch (Resources.NotFoundException | UnsupportedOperationException unused) {
            }
        }
        if (this.f1332l != null || (strJ = x2Var.j(i6)) == null) {
            return;
        }
        if (this.f1331k != -1) {
            this.f1332l = u0.a(Typeface.create(strJ, 0), this.f1331k, (this.f1330j & 2) != 0);
        } else {
            this.f1332l = Typeface.create(strJ, this.f1330j);
        }
    }
}
