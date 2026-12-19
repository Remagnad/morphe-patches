package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class v {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static v f1319b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public h2 f1320a;

    static {
        PorterDuff.Mode mode = PorterDuff.Mode.SRC_IN;
    }

    public static synchronized v a() {
        if (f1319b == null) {
            c();
        }
        return f1319b;
    }

    public static synchronized void c() {
        if (f1319b == null) {
            v vVar = new v();
            f1319b = vVar;
            vVar.f1320a = h2.a();
            h2 h2Var = f1319b.f1320a;
            f.u0 u0Var = new f.u0(5);
            synchronized (h2Var) {
                h2Var.f1061d = u0Var;
            }
        }
    }

    public static void d(Drawable drawable, j4 j4Var, int[] iArr) {
        PorterDuff.Mode mode = h2.f1055e;
        int[] state = drawable.getState();
        Rect rect = h1.f1054a;
        if (!(drawable.mutate() == drawable)) {
            Log.d("ResourceManagerInternal", "Mutated drawable is not the same instance as the input.");
            return;
        }
        if ((drawable instanceof LayerDrawable) && drawable.isStateful()) {
            drawable.setState(new int[0]);
            drawable.setState(state);
        }
        boolean z2 = j4Var.f1118b;
        if (!z2 && !j4Var.f1117a) {
            drawable.clearColorFilter();
            return;
        }
        PorterDuffColorFilter porterDuffColorFilterE = null;
        ColorStateList colorStateList = z2 ? (ColorStateList) j4Var.f1119c : null;
        PorterDuff.Mode mode2 = j4Var.f1117a ? (PorterDuff.Mode) j4Var.f1120d : h2.f1055e;
        if (colorStateList != null && mode2 != null) {
            porterDuffColorFilterE = h2.e(colorStateList.getColorForState(iArr, 0), mode2);
        }
        drawable.setColorFilter(porterDuffColorFilterE);
    }

    public final synchronized Drawable b(Context context, int i6) {
        return this.f1320a.c(context, i6);
    }
}
