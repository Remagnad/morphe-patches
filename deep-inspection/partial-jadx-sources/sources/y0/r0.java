package y0;

import android.view.View;
import android.view.WindowInsets;

/* JADX INFO: loaded from: classes.dex */
public abstract class r0 {
    public static y1 a(View view) {
        WindowInsets rootWindowInsets = view.getRootWindowInsets();
        if (rootWindowInsets == null) {
            return null;
        }
        y1 y1VarF = y1.f(null, rootWindowInsets);
        w1 w1Var = y1VarF.f25905a;
        w1Var.m(y1VarF);
        w1Var.d(view.getRootView());
        return y1VarF;
    }

    public static int b(View view) {
        return view.getScrollIndicators();
    }

    public static void c(View view, int i6) {
        view.setScrollIndicators(i6);
    }

    public static void d(View view, int i6, int i10) {
        view.setScrollIndicators(i6, i10);
    }
}
