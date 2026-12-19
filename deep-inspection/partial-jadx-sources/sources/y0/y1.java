package y0;

import android.view.View;
import android.view.WindowInsets;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class y1 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final y1 f25904b = v1.f25893f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final w1 f25905a;

    public y1(WindowInsets windowInsets) {
        this.f25905a = new v1(this, windowInsets);
    }

    public static y1 f(View view, WindowInsets windowInsets) {
        windowInsets.getClass();
        y1 y1Var = new y1(windowInsets);
        if (view != null) {
            WeakHashMap weakHashMap = y0.f25901a;
            if (n0.b(view)) {
                y1 y1VarA = r0.a(view);
                w1 w1Var = y1Var.f25905a;
                w1Var.m(y1VarA);
                w1Var.d(view.getRootView());
            }
        }
        return y1Var;
    }

    public final int a() {
        return this.f25905a.h().f21084d;
    }

    public final int b() {
        return this.f25905a.h().f21081a;
    }

    public final int c() {
        return this.f25905a.h().f21083c;
    }

    public final int d() {
        return this.f25905a.h().f21082b;
    }

    public final WindowInsets e() {
        w1 w1Var = this.f25905a;
        if (w1Var instanceof r1) {
            return ((r1) w1Var).f25885c;
        }
        return null;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof y1)) {
            return false;
        }
        return x0.c.a(this.f25905a, ((y1) obj).f25905a);
    }

    public final int hashCode() {
        w1 w1Var = this.f25905a;
        if (w1Var == null) {
            return 0;
        }
        return w1Var.hashCode();
    }

    public y1() {
        this.f25905a = new w1(this);
    }
}
