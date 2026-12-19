package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.TypedValue;

/* JADX INFO: loaded from: classes.dex */
public final class x2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f1356a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TypedArray f1357b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public TypedValue f1358c;

    public x2(Context context, TypedArray typedArray) {
        this.f1356a = context;
        this.f1357b = typedArray;
    }

    public static x2 m(Context context, AttributeSet attributeSet, int[] iArr, int i6) {
        return new x2(context, context.obtainStyledAttributes(attributeSet, iArr, i6, 0));
    }

    public final boolean a(int i6, boolean z2) {
        return this.f1357b.getBoolean(i6, z2);
    }

    public final ColorStateList b(int i6) {
        int resourceId;
        ColorStateList colorStateListC;
        TypedArray typedArray = this.f1357b;
        return (!typedArray.hasValue(i6) || (resourceId = typedArray.getResourceId(i6, 0)) == 0 || (colorStateListC = n0.g.c(this.f1356a, resourceId)) == null) ? typedArray.getColorStateList(i6) : colorStateListC;
    }

    public final int c(int i6, int i10) {
        return this.f1357b.getDimensionPixelOffset(i6, i10);
    }

    public final int d(int i6, int i10) {
        return this.f1357b.getDimensionPixelSize(i6, i10);
    }

    public final Drawable e(int i6) {
        int resourceId;
        TypedArray typedArray = this.f1357b;
        return (!typedArray.hasValue(i6) || (resourceId = typedArray.getResourceId(i6, 0)) == 0) ? typedArray.getDrawable(i6) : k9.c.E(this.f1356a, resourceId);
    }

    public final Drawable f(int i6) {
        int resourceId;
        Drawable drawableD;
        if (!this.f1357b.hasValue(i6) || (resourceId = this.f1357b.getResourceId(i6, 0)) == 0) {
            return null;
        }
        v vVarA = v.a();
        Context context = this.f1356a;
        synchronized (vVarA) {
            drawableD = vVarA.f1320a.d(context, resourceId, true);
        }
        return drawableD;
    }

    public final Typeface g(int i6, int i10, p0 p0Var) {
        int resourceId = this.f1357b.getResourceId(i6, 0);
        if (resourceId == 0) {
            return null;
        }
        if (this.f1358c == null) {
            this.f1358c = new TypedValue();
        }
        TypedValue typedValue = this.f1358c;
        ThreadLocal threadLocal = q0.p.f20480a;
        Context context = this.f1356a;
        if (context.isRestricted()) {
            return null;
        }
        return q0.p.c(context, resourceId, typedValue, i10, p0Var, true, false);
    }

    public final int h(int i6, int i10) {
        return this.f1357b.getInt(i6, i10);
    }

    public final int i(int i6, int i10) {
        return this.f1357b.getResourceId(i6, i10);
    }

    public final String j(int i6) {
        return this.f1357b.getString(i6);
    }

    public final CharSequence k(int i6) {
        return this.f1357b.getText(i6);
    }

    public final boolean l(int i6) {
        return this.f1357b.hasValue(i6);
    }

    public final void n() {
        this.f1357b.recycle();
    }
}
