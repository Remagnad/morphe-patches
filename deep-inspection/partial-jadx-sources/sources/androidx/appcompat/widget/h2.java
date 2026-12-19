package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.TypedValue;
import com.sec.android.app.launcher.R;
import java.lang.ref.WeakReference;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class h2 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static h2 f1056f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WeakHashMap f1058a = new WeakHashMap(0);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public TypedValue f1059b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f1060c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public f.u0 f1061d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final PorterDuff.Mode f1055e = PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final g2 f1057g = new g2();

    public static synchronized h2 a() {
        if (f1056f == null) {
            f1056f = new h2();
        }
        return f1056f;
    }

    public static synchronized PorterDuffColorFilter e(int i6, PorterDuff.Mode mode) {
        PorterDuffColorFilter porterDuffColorFilter;
        g2 g2Var = f1057g;
        g2Var.getClass();
        int i10 = (i6 + 31) * 31;
        porterDuffColorFilter = (PorterDuffColorFilter) g2Var.b(Integer.valueOf(mode.hashCode() + i10));
        if (porterDuffColorFilter == null) {
            porterDuffColorFilter = new PorterDuffColorFilter(i6, mode);
            g2Var.getClass();
        }
        return porterDuffColorFilter;
    }

    public final synchronized Drawable b(Context context, long j10) {
        androidx.collection.d dVar = (androidx.collection.d) this.f1058a.get(context);
        if (dVar == null) {
            return null;
        }
        WeakReference weakReference = (WeakReference) dVar.d(null, j10);
        if (weakReference != null) {
            Drawable.ConstantState constantState = (Drawable.ConstantState) weakReference.get();
            if (constantState != null) {
                return constantState.newDrawable(context.getResources());
            }
            int iG = k9.c.g(dVar.f1412h, dVar.f1414j, j10);
            if (iG >= 0) {
                Object[] objArr = dVar.f1413i;
                Object obj = objArr[iG];
                Object obj2 = androidx.collection.d.f1410k;
                if (obj != obj2) {
                    objArr[iG] = obj2;
                    dVar.f1411e = true;
                }
            }
        }
        return null;
    }

    public final synchronized Drawable c(Context context, int i6) {
        return d(context, i6, false);
    }

    /* JADX WARN: Code restructure failed: missing block: B:15:0x002b, code lost:
    
        if (((r0 instanceof s3.m) || "android.graphics.drawable.VectorDrawable".equals(r0.getClass().getName())) != false) goto L16;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final synchronized Drawable d(Context context, int i6, boolean z2) {
        Drawable drawableB;
        try {
            if (!this.f1060c) {
                this.f1060c = true;
                Drawable drawableC = c(context, R.drawable.abc_vector_test);
                if (drawableC != null) {
                }
                this.f1060c = false;
                throw new IllegalStateException("This app has been built with an incorrect configuration. Please configure your build for VectorDrawableCompat.");
            }
            if (this.f1059b == null) {
                this.f1059b = new TypedValue();
            }
            TypedValue typedValue = this.f1059b;
            context.getResources().getValue(i6, typedValue, true);
            drawableB = b(context, (((long) typedValue.assetCookie) << 32) | ((long) typedValue.data));
            Drawable drawable = null;
            if (drawableB == null) {
                drawableB = null;
            }
            if (drawableB == null) {
                Object obj = n0.g.f17990a;
                drawableB = o0.b.b(context, i6);
            }
            if (drawableB != null) {
                f(context, i6);
                if (!z2) {
                    drawable = drawableB;
                }
                drawableB = drawable;
            }
            if (drawableB != null) {
                Rect rect = h1.f1054a;
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return drawableB;
    }

    public final synchronized ColorStateList f(Context context, int i6) {
        f.u0 u0Var = this.f1061d;
        return null;
    }
}
