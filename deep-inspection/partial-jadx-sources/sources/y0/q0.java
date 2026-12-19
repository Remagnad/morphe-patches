package y0;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.util.Log;
import android.view.View;
import android.view.WindowInsets;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public abstract class q0 {
    public static void a(WindowInsets windowInsets, View view) {
        View.OnApplyWindowInsetsListener onApplyWindowInsetsListener = (View.OnApplyWindowInsetsListener) view.getTag(R.id.tag_window_insets_animation_callback);
        if (onApplyWindowInsetsListener != null) {
            onApplyWindowInsetsListener.onApplyWindowInsets(view, windowInsets);
        }
    }

    public static y1 b(View view, y1 y1Var, Rect rect) {
        WindowInsets windowInsetsE = y1Var.e();
        if (windowInsetsE != null) {
            return y1.f(view, view.computeSystemWindowInsets(windowInsetsE, rect));
        }
        rect.setEmpty();
        return y1Var;
    }

    public static boolean c(View view, float f10, float f11, boolean z2) {
        return view.dispatchNestedFling(f10, f11, z2);
    }

    public static boolean d(View view, float f10, float f11) {
        return view.dispatchNestedPreFling(f10, f11);
    }

    public static boolean e(View view, int i6, int i10, int[] iArr, int[] iArr2) {
        return view.dispatchNestedPreScroll(i6, i10, iArr, iArr2);
    }

    public static boolean f(View view, int i6, int i10, int i11, int i12, int[] iArr) {
        return view.dispatchNestedScroll(i6, i10, i11, i12, iArr);
    }

    public static ColorStateList g(View view) {
        return view.getBackgroundTintList();
    }

    public static PorterDuff.Mode h(View view) {
        return view.getBackgroundTintMode();
    }

    public static float i(View view) {
        return view.getElevation();
    }

    public static y1 j(View view) {
        if (n1.f25879d && view.isAttachedToWindow()) {
            try {
                Object obj = n1.f25876a.get(view.getRootView());
                if (obj != null) {
                    Rect rect = (Rect) n1.f25877b.get(obj);
                    Rect rect2 = (Rect) n1.f25878c.get(obj);
                    if (rect != null && rect2 != null) {
                        p1 p1Var = new p1();
                        p1Var.c(r0.c.a(rect.left, rect.top, rect.right, rect.bottom));
                        p1Var.d(r0.c.a(rect2.left, rect2.top, rect2.right, rect2.bottom));
                        y1 y1VarB = p1Var.b();
                        y1VarB.f25905a.m(y1VarB);
                        y1VarB.f25905a.d(view.getRootView());
                        return y1VarB;
                    }
                }
            } catch (IllegalAccessException e3) {
                Log.w("WindowInsetsCompat", "Failed to get insets from AttachInfo. " + e3.getMessage(), e3);
            }
        }
        return null;
    }

    public static String k(View view) {
        return view.getTransitionName();
    }

    public static float l(View view) {
        return view.getTranslationZ();
    }

    public static float m(View view) {
        return view.getZ();
    }

    public static boolean n(View view) {
        return view.hasNestedScrollingParent();
    }

    public static boolean o(View view) {
        return view.isImportantForAccessibility();
    }

    public static boolean p(View view) {
        return view.isNestedScrollingEnabled();
    }

    public static void q(View view, ColorStateList colorStateList) {
        view.setBackgroundTintList(colorStateList);
    }

    public static void r(View view, PorterDuff.Mode mode) {
        view.setBackgroundTintMode(mode);
    }

    public static void s(View view, float f10) {
        view.setElevation(f10);
    }

    public static void t(View view, boolean z2) {
        view.setNestedScrollingEnabled(z2);
    }

    public static void u(View view, x xVar) {
        if (xVar == null) {
            view.setOnApplyWindowInsetsListener((View.OnApplyWindowInsetsListener) view.getTag(R.id.tag_window_insets_animation_callback));
        } else {
            view.setOnApplyWindowInsetsListener(new p0(view, xVar));
        }
    }

    public static void v(View view, String str) {
        view.setTransitionName(str);
    }

    public static void w(View view, float f10) {
        view.setTranslationZ(f10);
    }

    public static void x(View view, float f10) {
        view.setZ(f10);
    }

    public static boolean y(View view, int i6) {
        return view.startNestedScroll(i6);
    }

    public static void z(View view) {
        view.stopNestedScroll();
    }
}
